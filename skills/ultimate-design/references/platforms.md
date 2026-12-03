# Platforms and dense data

The rest of this skill leans on the web and iOS. This file covers what changes on Android, on desktop, and in data-heavy screens. When you build for a native platform, use its own components and motion system first, and use the general rules for anything custom.

Contents: Android · iOS · desktop · data-dense screens and dashboards

## Android (Material 3)

**Use the platform's motion tokens instead of the web curves.** Material 3 gives a fixed set of easings and durations. Use them, so custom motion matches the system's:

| Use | Easing |
|---|---|
| Most motion, on screen | Emphasized (`MotionTokens.EasingEmphasizedCubicBezier`) or Standard `cubic-bezier(0.2, 0, 0, 1)` |
| Entering, high emphasis | Emphasized decelerate `cubic-bezier(0.05, 0.7, 0.1, 1)` |
| Leaving, high emphasis | Emphasized accelerate `cubic-bezier(0.3, 0, 0.8, 0.15)` |
| Entering, utility | Standard decelerate `cubic-bezier(0, 0, 0, 1)` |
| Leaving, utility | Standard accelerate `cubic-bezier(0.3, 0, 1, 1)` |

Durations come as tokens from Short1 (50ms) to ExtraLong4 (1000ms). Pick the token instead of a raw number, and keep the same ratios as elsewhere in this skill: small feedback short, big moves longer, exits shorter than entries.

**Support predictive back.** On recent Android versions the back swipe previews where it goes (back-to-home, cross-activity). Don't intercept back with `onBackPressed` or `KEYCODE_BACK`. Use `OnBackPressedCallback` (AndroidX Activity 1.6+) or, in Compose, `PredictiveBackHandler`, and drive your own sheet or screen animation from the gesture's `progress` so it follows the finger 1:1 (Direct manipulation). If the gesture is cancelled, animate back to the resting state.

**Targets and shape.** Touch targets are at least 48×48dp. Use the system bottom sheet, snackbar and dialog components before building your own, because they already handle fling, scrim, insets and TalkBack.

**Respect the system animation scale.** Android lets people slow down or turn off animations in settings. Read it, and treat "off" like `prefers-reduced-motion`.

## iOS

Use `UINavigationController` and SwiftUI navigation for push and pop, so the edge swipe and its interactive timing come for free. Use the system sheet with detents before a custom one. Prefer springs (`.spring`, `UISpringTimingParameters`) for anything the user touches, since they pick up the finger's velocity. Honor Reduce Motion (`UIAccessibility.isReduceMotionEnabled`, `@Environment(\.accessibilityReduceMotion)`) the same way as `prefers-reduced-motion`. Targets are at least 44×44pt.

## Desktop (web apps and native)

Desktop users have a precise pointer, a keyboard and a big screen, so the rules shift:

- **Keyboard first.** Every action reachable by Tab in a sensible order, with a visible focus ring. Escape closes the top layer. Enter submits. Arrow keys move inside lists, menus and grids. Frequent actions get shortcuts, and they're shown in menus and tooltips (Recognition).
- **Hover is a real state here,** but never the only way to reveal something important. Pair hover-revealed actions with a visible "…" menu or a right-click menu.
- **Density can go up.** Targets can be smaller than 44px for pointer-only UIs (24×24px is the WCAG 2.2 minimum), but keep primary actions large.
- **Motion gets shorter.** On big screens with frequent use, lean to the low end of every duration range (Frequency of use). Panels and menus that open dozens of times a day should feel nearly instant.
- **Resizable windows.** Layout reflows at every width, not just at phone/tablet/desktop breakpoints. Nothing clips at 1024px or below.

## Data-dense screens and dashboards

Data screens are read and compared, not admired. Part 1's "spend your boldness in one place" still applies, but the bold thing is usually the one number or chart that answers the main question.

- **Numbers:** `font-variant-numeric: tabular-nums` everywhere numbers sit in columns or update live. Right-align numeric columns, left-align text. Same decimals within a column. Units in the header, not in every cell.
- **Don't animate refreshes.** Values that refresh on a timer just swap. Use the odometer only for a single number the user is watching change because of their own action. Flash a cell's background briefly (about 1s fade) only if people need to notice which values moved.
- **Tables:** sticky header row, and a sticky first column when scrolling sideways. Row hover highlight on desktop. Zebra stripes or hairlines, not both. Sorting moves rows with FLIP only for short tables. Long tables just re-render.
- **Loading:** keep the old data visible and dimmed while new data loads, instead of a skeleton every time (Spinner delay). Skeletons only on first load.
- **Empty and error states** say what's missing and what to do ("No orders in this range. Widen the date range."), not just "No data".
- **Charts:** one message per chart, written as its title ("Revenue doubled since March"). Label lines directly instead of using a legend when there are 4 or fewer series. Start bar charts at zero. Don't encode meaning in color alone.
