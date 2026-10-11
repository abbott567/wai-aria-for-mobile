# `spinbutton`

A numeric stepper. Two buttons on iOS, a slider on Compose, a number field on the web.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Weak | Partial | Partial | Weak | **Weak** |

## What the tests show

The web says "Quantity incrementable number field". SwiftUI's `Stepper` was exposed as separate "Decrement" and "Increment" buttons, not an adjustable. Compose's value picker role was announced as "slider". Nothing says spin button.

## Screen reader output

Verbatim from the saved runs, section 30 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 30. spinbutton
Quantity
2 Insertion at beginning of text. Quantity incrementable number field
end of 30. spinbutton region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
30. spinbutton, Heading
Quantity: 2, Decrement 2, Button
Quantity: 2, Increment 2, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
30. spinbutton. Heading
Compose: Role.ValuePicker + setProgress
(hint) 'Swipe up' or 'Swipe down' to adjust
2. Slider
Quantity
(hint) Double-tap to activate.
Dash. Button
2
(hint) Double-tap to activate.
+. Button
```

## UIKit

**Rating: Partial.** Use `UIStepper`, or the `.adjustable` trait on a custom view so the value can be swiped.

API: `.adjustable` trait; `UIStepper` (state + action)

## SwiftUI

**Rating: Partial.** `Stepper` works but is heard as two buttons. For a single adjustable element use `.accessibilityAdjustableAction {}`.

API: `Stepper`, which VoiceOver exposes as separate increment and decrement buttons; `.accessibilityAdjustableAction {}` for a real adjustable (state + action)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Quantity: 2, Decrement 2, Button" and "Quantity: 2, Increment 2, Button" for a `Stepper`; VoiceOver exposes it as two buttons, not an adjustable

## Android Views

**Rating: Weak.** Use `NumberPicker`, or range info plus a role description on a custom node.

API: none; `NumberPicker` widget, or `setRangeInfo()` + role description (workaround)

## Jetpack Compose

**Rating: Partial.** Use `progressSemantics` with `setProgress`; the value picker role is spoken as slider.

API: `Role.ValuePicker`, which expects scroll events; `progressSemantics` + `setProgress` (state + action)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "2, slider" for a row with `Role.ValuePicker`, then its parts "Quantity", "Dash, button", "2", "+, button"; the value picker role is spoken as slider

## React Native

**Rating: Partial.** Use `accessibilityRole="adjustable"` with increment and decrement actions; `spinbutton` is spoken as value text on iOS only.

API: `role="spinbutton"` / `accessibilityRole="spinbutton"`; spoken as value text on iOS, no trait (state / value)

## Flutter

**Rating: Weak.** Use the slider machinery; the spin button role reaches only the web.

API: `SemanticsRole.spinButton` exists but does nothing on mobile; use the slider machinery (workaround)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "2 Insertion at beginning of text. Quantity incrementable number field"

---

Sources and index: [Appt accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value), [Roles](../roles.md)
