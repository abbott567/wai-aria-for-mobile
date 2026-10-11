# `button`

A button. Exact everywhere.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## What the tests show

Every platform said the name and "button" and nothing else. Compose's clickable box with the button role sounded the same as a real `Button`.

## Screen reader output

Verbatim from the saved runs, section 22 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 22. button
Save button
end of 22. button region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
22. button, Heading
Save, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
(hint) Double-tap to activate.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
App Tester
```

## UIKit

**Rating: Exact.** Use `UIButton`, or the `.button` trait on a custom view.

API: `.button` trait; `UIButton` sets it (state)

## SwiftUI

**Rating: Exact.** Use `Button`, or `.accessibilityAddTraits(.isButton)` on a custom tappable view.

API: `Button`; `.accessibilityAddTraits(.isButton)` on anything else (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Save, Button"

## Android Views

**Rating: Exact.** Use `Button`, or set the node's class name to `Button`.

API: `className = Button::class.java.name` on the node; `Button` widget sets it (state)

## Jetpack Compose

**Rating: Exact.** Use `Button`, or `Modifier.clickable(role = Role.Button)`.

API: `Modifier.clickable(role = Role.Button)` or `semantics { role = Role.Button }` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Save, button" for `Button`, and the same for a `Box` with `clickable(role = Role.Button)`

## React Native

**Rating: Exact.** Use `role="button"` or `accessibilityRole="button"`.

API: `role="button"` / `accessibilityRole="button"` (state)

## Flutter

**Rating: Exact.** Set `button: true` on `Semantics`.

API: `Semantics(button: true)`; iOS `.button`, Android `Button` class (state)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Save button"

---

Sources and index: [Appt accessibility-role](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-role), [Roles](../roles.md)
