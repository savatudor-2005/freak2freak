import Foundation
import Security

/// ``TokenStore`` backed by the iOS Keychain, so the token survives relaunches.
/// The Keychain is the right place for a credential (unlike plaintext
/// UserDefaults). The `SecItem*` calls are synchronous C APIs; the `actor`
/// serializes access. This is the default store for ``APIClient``.
actor KeychainTokenStore: TokenStore {
    static let shared = KeychainTokenStore()

    private let service: String
    private let account: String

    init(
        service: String = "com.example.freak2freak.auth",
        account: String = "bearerToken"
    ) {
        self.service = service
        self.account = account
    }

    /// The stored token, or `nil` if none is saved.
    var token: String? {
        get async {
            let query: [String: Any] = [
                kSecClass as String: kSecClassGenericPassword,
                kSecAttrService as String: service,
                kSecAttrAccount as String: account,
                kSecReturnData as String: true,
                kSecMatchLimit as String: kSecMatchLimitOne,
            ]

            var result: CFTypeRef?
            let status = SecItemCopyMatching(query as CFDictionary, &result)

            guard status == errSecSuccess,
                  let data = result as? Data,
                  let token = String(data: data, encoding: .utf8)
            else {
                return nil
            }
            return token
        }
    }

    /// Saves (or replaces) the token.
    func save(_ token: String) {
        SecItemDelete(baseQuery() as CFDictionary)   // delete-then-add upsert

        var attributes = baseQuery()
        attributes[kSecValueData as String] = Data(token.utf8)
        // Readable after first unlock post-reboot; never needed on the lock screen.
        attributes[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlock

        SecItemAdd(attributes as CFDictionary, nil)
    }

    /// Removes the token (call on logout).
    func clear() {
        SecItemDelete(baseQuery() as CFDictionary)
    }

    private func baseQuery() -> [String: Any] {
        [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
        ]
    }
}
