# Freak2Freak — Android

Feedback app for AgileFreaks. Send ⚡ Kudos or 🌱 Grow feedback to your teammates — from one freak to another.

Built with Jetpack Compose. Single dark theme. Six screens.

## Project Structure

```
app/src/main/java/com/freak2freak/
├── ui/
│   ├── theme/          Design system — colors, typography, shapes, theme wrapper
│   ├── components/     Reusable composables shared across more than one screen
│   └── navigation/     NavHost and route definitions
├── domain/
│   └── model/          Pure Kotlin data classes — no Android or Compose imports
└── data/
    └── fake/           Hardcoded dummy data used during development
```

### `ui/theme/`
The design system. All color tokens, font families, text styles, shapes, and the `FreakTheme` wrapper live here. Nothing outside this package should hardcode a color value or font size.

### `ui/components/`
Composables that appear on more than one screen. Each component lives in its own file and must have a `@Preview`.

### `ui/navigation/`
Route definitions and the app's navigation graph.

### `domain/model/`
Plain Kotlin data classes representing the core concepts of the app. No Android, no Compose, no imports from `ui/` or `data/`.

### `data/fake/`
Hardcoded data used during development. Stays useful for `@Preview` even after real data is introduced.

## Phases

### Phase 1 — Design System
Set up the full design system before writing any screens. Every color token, text style, shape, and reusable component should be defined and previewed here first.

### Phase 2 — Screens & Navigation
Build each screen using the design system and dummy data. Wire everything together with navigation. No real API calls yet.

### Phase 3 — Real Data
Replace dummy data with real API responses. Each screen gets a ViewModel and the app talks to the backend.

## Rules

- **Never hardcode colors or text sizes in screen files.** Use color constants from `Color.kt` and `FreakTheme.textStyles` for text.
- **Screens are stateless composables.** They receive data as parameters and emit events via lambdas. ViewModels come in Phase 3.
- **`domain/model/` is the single source of truth for data shapes.** It cannot import anything from `ui/`, `data/`, or Android itself.
- **Build bottom-up.** Components → Screens → Navigation. Don't build a screen before its components exist and are previewed.
- **Every component needs a `@Preview` before you move on.** Set `backgroundColor = 0xFF1A1B17` on the preview annotation so it renders on the actual dark background.
- **`ui/components/` is only for composables used on more than one screen.** Single-screen composables stay in their screen file.
