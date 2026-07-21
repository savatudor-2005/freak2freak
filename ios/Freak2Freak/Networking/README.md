# Networking & feature API pattern

The app uses plain **MVVM + a small networking core**. Login is fully
implemented and is the reference; Home, Feedback, and Profile are scaffolded
with `// TODO (students)` placeholders you fill in.

## The networking core (`Networking/`)

You should not need to change these — just use them:

- **`APIConfig`** – the base URL (`https://f2f.techmeetup.dev/v1`).
- **`Endpoint`** – describes one request (path, method, body, auth). Build one
  inline, or use `Endpoint.json(_:method:body:)` for a JSON body.
- **`APIClient`** – the only type that touches `URLSession`. Send a request with
  `send(_:)` (decodes the JSON response) or `sendExpectingNoContent(_:)` (for
  `204` responses). It attaches the bearer token and maps failures to `APIError`.
- **`KeychainTokenStore`** – persists the login token across launches.
- **`APIError`** – every failure; `.userMessage` is safe to show in the UI.

## The per-feature pattern (3 files)

Each feature is three small files — look at `Features/Login/` for a complete,
working example:

1. **`XModels.swift`** – `Codable` structs matching the JSON. Used directly, no
   DTO/domain split.
2. **`XService.swift`** – an `XService` protocol + a `LiveXService` struct that
   builds its endpoints and calls `APIClient`. The ViewModel depends on the
   protocol so tests/previews can inject a fake.
3. **`XViewModel.swift`** – `@Observable @MainActor`; holds the state the View
   renders (data, `isLoading`, `errorMessage`) and calls the service.

### To implement a placeholder

1. Fix the model fields in `XModels.swift` to match the real API response.
2. Replace the `// TODO` in `LiveXService` with the real `client.send(...)` call.
3. In the View, create the ViewModel with `@State` and call its `load()` (e.g.
   from `.task { }`), then render its data instead of the hardcoded samples.

That's it — no `URLSession`, decoding, or token handling in the feature code.
