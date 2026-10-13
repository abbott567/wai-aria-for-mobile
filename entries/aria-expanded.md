# `aria-expanded`

**On the web:** Tells the user whether a disclosure or menu button is open, and announces the change when it opens.

A web screen reader said: "Show details collapsed button, then expanded on activation"

**In short:** A control that reports expanded or collapsed. Value text on iOS, actions on Android, nothing on Flutter's iOS side.

## What to ask for

### iOS

- **UIKit: Yes, with a difference.** Set `accessibilityValue` to "Expanded" or "Collapsed" and update it when the state changes; VoiceOver announces the new value. API: `accessibilityValue = "Expanded"` / `"Collapsed"`.
- **SwiftUI: Yes, with a difference.** Use `.accessibilityValue("Expanded")` / `"Collapsed"` bound to the state. API: `.accessibilityValue("Expanded")`.

What the user hears with VoiceOver: "Show details, Collapsed, Button, then Show details, expanded"

### Android

- **Android Views: Yes, with a difference.** Add `ACTION_EXPAND` or `ACTION_COLLAPSE` to the node and handle it in `performAccessibilityAction`. If the change itself must be announced, add `setStateDescription` as well and accept the doubled state on focus. API: `ACTION_EXPAND` / `ACTION_COLLAPSE` handled in `performAccessibilityAction`, which TalkBack 17 speaks as a state on focus but not on change; add `setStateDescription` (API 30, a compat extra before) to have the change announced, accepting a doubled state on focus.
- **Jetpack Compose: Yes, with a difference.** Use `semantics { expand {} }` and `collapse {}` bound to the state. Add `stateDescription` only if the change must be announced; it doubles the state on focus. API: `semantics { expand {} collapse {} }`, which TalkBack 17 speaks as a state on focus but not on change; add `stateDescription` to have the change announced, accepting a doubled state on focus.

What the user hears with TalkBack: "collapsed, Show details, button, then only a beep on activation"

### React Native

- **React Native: Yes, with a difference.** Use `aria-expanded` or `accessibilityState={{ expanded }}`. On iOS React Native appends "expanded" or "collapsed" to the value string. API: `aria-expanded` / `accessibilityState={{ expanded }}`; on iOS RN appends "expanded" / "collapsed" to the value string.

### Flutter

- **Flutter: No.** Set `expanded:` with `onExpand` and `onCollapse`. Only Android hears it, and only as actions below API 36; on iOS nothing is conveyed, so put the state in the label. API: `Semantics(expanded:)` + `onExpand` / `onCollapse`; Android gets the expand / collapse actions, and `setExpandedState()` on API 36+; the iOS bridge ignores it.

## Why

The web says "Show details, collapsed, button" and announces the change at once. iOS has no trait, but a value string sounds identical: "Show details, Collapsed, Button", then "Show details, expanded" on activation. Android models the state as expand and collapse actions, and TalkBack 17 does speak "collapsed" from the actions alone on focus, but a change is only a beep. Adding a state description makes the change audible at the cost of "Collapsed, collapsed" on focus. Neither Android form gives both at once, which is why it stays Partial. Flutter's iOS bridge ignores the expanded flag entirely.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | None | **None** |

## Screen reader output

Verbatim from the saved runs, section 5 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 5. aria-expanded
A disclosure button that reports expanded or collapsed.
Show details collapsed button
end of 5. aria-expanded region
[activation run on "Show details"]
[focused] Show details collapsed button
[activated] Show details expanded button
[moved away and back] Show details expanded button
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
5. aria-expanded, Heading
SwiftUl: accessibility Value Expanded slash Collapsed
Show details Collapsed, Button
[activation run on "Show details"]
[focused] Show details Collapsed, Button
[activated] Search, Button
[moved away and back] Search, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
5. aria-expanded. Heading
Compose: expand / collapse actions alone, then with stateDescription. Views: actions handled in performAccessibilityAction
(hint) Double-tap to activate.. Actions available; use Tap with three fingers to view.
collapsed. Show details (actions only). Button
(hint) Double-tap to activate.. Actions available; use Tap with three fingers to view.
collapsed. Collapsed. Show details (actions + stateDescription). Button
(hint) Double-tap to activate.. Actions available; use Tap with three fingers to view.
collapsed. SHOW DETAILS (VIEWS, ACTIONS ONLY). Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Show details, collapsed, button" with `accessibilityValue`; after activation "Show details, expanded"; then "Delivery takes 3 to 5 days"
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Collapsed, collapsed, show details views, button, double tap to activate, actions available..." for a button with `ACTION_EXPAND` added and `setStateDescription("Collapsed")`. Double tap did nothing and the expand action said "action not supported" because the probe had not implemented either; fixed afterwards
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026, after the fix: "Collapsed, show details views actions only, button, double tap to activate, actions available, use tap with three fingers to view"; on activation only a muted beep until focus left and returned, then "Expanded, show details views actions only, button..."
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Collapsed, collapsed, show details, button, double tap to activate, actions available, swipe up or swipe down and double tap to activate" with both the expand action and `stateDescription = "Collapsed"`; after activation "Expanded, expanded, show details, button..."; then "Delivery takes 3 to 5 days". The state was spoken once by TalkBack from the action and once from the description
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026, second pass: actions only, "Collapsed, show details, actions only, button, double tap to activate, actions available, use tap with three fingers to view"; on activation only a muted beep, no announcement, until focus left and returned, then "Expanded, show details, actions only, button...". Actions plus stateDescription, "Collapsed, collapsed, show details, actions plus state description, button..."; on activation "Expanded" at once; on return "Expanded, expanded, ..."
- **Web:** Safari on macOS with VoiceOver, 1 Oct 2026: "Show details, collapsed, button"; after activation "Show details, expanded, button"; then "Delivery takes 3 to 5 days"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Show details collapsed button"; after activation "Show details expanded button" at once

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
