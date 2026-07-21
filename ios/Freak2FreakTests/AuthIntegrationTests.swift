import Foundation
import Testing
@testable import Freak2Freak

/// End-to-end tests for the login flow against the backend
/// (``APIConfig/baseURL``).
///
/// These are real network + real Keychain tests, not mocks — they prove the
/// whole stack (Endpoint → APIClient → decoding → TokenStore) works and that
/// the issued token actually survives a "relaunch".
struct AuthIntegrationTests {

    /// A dedicated Keychain store so tests never touch the app's real token.
    ///
    /// The `account` defaults to the **calling test's name** (`#function` is
    /// evaluated in the caller's context), so tests running in parallel each get
    /// their own isolated Keychain slot. Calling it twice inside one test
    /// returns two instances pointing at the *same* slot — which is exactly what
    /// simulates a relaunch.
    private func makeStore(account: String = #function) -> KeychainTokenStore {
        KeychainTokenStore(service: "com.example.freak2freak.tests", account: account)
    }

    @Test
    func loginSucceedsAndTokenSurvivesRelaunch() async throws {
        let store = makeStore()
        await store.clear() // start from a clean slate

        let client = APIClient(tokenStore: store)
        let service = LiveAuthService(client: client, tokenStore: store)

        // 1. Real login round-trip against the backend.
        let user = try await service.login(
            email: "andrei@agilefreaks.com",
            password: "password"
        )
        #expect(user.email == "andrei@agilefreaks.com")
        #expect(user.fullName == "Andrei Popescu")

        // 2. The token was persisted to the Keychain by the service.
        let saved = await store.token
        #expect(saved?.isEmpty == false)

        // 3. A BRAND-NEW store instance — exactly what happens on the next app
        //    launch — reads the same token back. This is the "survives relaunch"
        //    proof: nothing is held in memory, it comes from the Keychain.
        let freshStoreAsOnNextLaunch = makeStore()
        let restored = await freshStoreAsOnNextLaunch.token
        #expect(restored == saved)

        // 4. Cleanup: clearing (as logout does) removes it for good.
        await freshStoreAsOnNextLaunch.clear()
        let afterLogout = await makeStore().token
        #expect(afterLogout == nil)
    }

    @Test
    func loginWithWrongPasswordSurfacesServerError() async throws {
        let store = makeStore()
        let service = LiveAuthService(
            client: APIClient(tokenStore: store),
            tokenStore: store
        )

        do {
            _ = try await service.login(
                email: "andrei@agilefreaks.com",
                password: "definitely-wrong"
            )
            Issue.record("Expected login to throw for an incorrect password")
        } catch let error as APIError {
            // Confirms the backend error envelope is decoded into `.server`.
            guard case let .server(status, code, _) = error else {
                Issue.record("Unexpected APIError: \(error)")
                return
            }
            #expect(status == 401)
            #expect(code == "invalid_credentials")
        }
    }

    @Test
    func logoutRevokesTokenServerSideAndClearsLocally() async throws {
        let store = makeStore()
        await store.clear()

        let client = APIClient(tokenStore: store)
        let service = LiveAuthService(client: client, tokenStore: store)

        _ = try await service.login(
            email: "andrei@agilefreaks.com",
            password: "password"
        )
        let saved = await store.token
        #expect(saved?.isEmpty == false)

        // Server-side revocation: the first logout with the valid token returns
        // 204; reusing the SAME token afterwards is rejected because it's now
        // revoked. (We call the client directly so the token isn't cleared yet.)
        try await client.sendExpectingNoContent(
            Endpoint(path: "/auth/logout", method: .post)
        )

        do {
            try await client.sendExpectingNoContent(
                Endpoint(path: "/auth/logout", method: .post)
            )
            Issue.record("Expected the revoked token to be rejected on reuse")
        } catch let error as APIError {
            guard case let .server(status, _, _) = error else {
                Issue.record("Unexpected APIError: \(error)")
                return
            }
            #expect(status == 401)
        }

        // The service's logout() always clears the local token, even when the
        // (already-revoked) server call fails.
        await service.logout()
        let afterLogout = await store.token
        #expect(afterLogout == nil)
    }
}
