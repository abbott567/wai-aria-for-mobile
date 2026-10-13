# `spinbutton`

**On the web:** A numeric field stepped up and down with buttons or keys.

A web screen reader said: "Quantity incrementable number field"

**In short:** A numeric stepper. Two buttons on iOS, a slider on Compose, a number field on the web.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**One adjustable element.** Make the control one element with the `.adjustable` trait, an `accessibilityValue` of the number, and `accessibilityIncrement()` / `accessibilityDecrement()`, so VoiceOver reads "Quantity, 2, adjustable" and the value can be swiped. `UIStepper` works but VoiceOver reads it as two buttons, "Quantity, decrement, button" and "Quantity, increment, button".

Docs: [UIAccessibilityTraits.adjustable](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/adjustable), [accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue), [accessibilityIncrement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityincrement()), [accessibilityDecrement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitydecrement()), [UIStepper](https://developer.apple.com/documentation/uikit/uistepper)

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use Stepper, or one adjustable element.** `Stepper` works but VoiceOver reads it as two buttons, "Quantity: 2, increment, button". For a single element add `.accessibilityValue("2")` and `.accessibilityAdjustableAction {}` to the control.

Docs: [Stepper](https://developer.apple.com/documentation/swiftui/stepper), [accessibilityValue](https://developer.apple.com/documentation/swiftui/view/accessibilityvalue(_:)), [accessibilityAdjustableAction](https://developer.apple.com/documentation/swiftui/view/accessibilityadjustableaction(_:))

What the user hears with VoiceOver: "Quantity: 2, Increment 2, Button, as two buttons"

### Android

#### Android Views

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use NumberPicker.** Use `NumberPicker`, accepting that TalkBack reads it as three elements, a decrement button, an edit box with the value and an increment button. For a single adjustable element, set `rangeInfo` on a custom node with `ACTION_SET_PROGRESS` handled, which TalkBack reads as a slider.

Docs: [NumberPicker](https://developer.android.com/reference/android/widget/NumberPicker), [AccessibilityNodeInfoCompat.setRangeInfo](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setRangeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat.RangeInfoCompat))

#### Jetpack Compose

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Progress semantics with setProgress.** Add `Modifier.progressSemantics(value, range, steps)` and `semantics { setProgress { ...; true } }`; TalkBack reads it as a slider. The value picker role is also spoken as slider.

Docs: [progressSemantics](https://developer.android.com/reference/kotlin/androidx/compose/foundation/package-summary), [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "2, slider"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Adjustable role.** Set `accessibilityRole="adjustable"` with increment and decrement actions; `spinbutton` is spoken as value text on iOS only.

Docs: [accessibilityRole](https://reactnative.dev/docs/accessibility#accessibilityrole)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use the slider machinery.** Pass `value:` with `onIncrease` and `onDecrease`; the spin button role reaches only the web.

Docs: [SemanticsProperties.value](https://api.flutter.dev/flutter/semantics/SemanticsProperties/value.html), [SemanticsProperties.onIncrease](https://api.flutter.dev/flutter/semantics/SemanticsProperties/onIncrease.html), [SemanticsProperties.onDecrease](https://api.flutter.dev/flutter/semantics/SemanticsProperties/onDecrease.html)

## Why

The web says "Quantity incrementable number field". SwiftUI's `Stepper` was exposed as separate "Decrement" and "Increment" buttons, not an adjustable. Compose's value picker role was announced as "slider". Nothing says spin button.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Weak | Partial | Partial | Weak | **Weak** |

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
Quantity 2, adjustable, Swipe up or down with one finger to adjust the value.
Quantity (UlKit),. Decrement, Button
Quantity (UlKit), Increment, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
30. spinbutton. Heading
(hint) 'Swipe up' or 'Swipe down' to adjust
2. Slider
Quantity
(hint) Double-tap to activate.
Dash. Button
2
(hint) Double-tap to activate.
+. Button
(hint) 'Swipe up' or 'Swipe down' to adjust. Double-tap to activate.. Double-tap and hold to long press.
1. Button
(hint) 'Swipe up' or 'Swipe down' to adjust. Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
2. Edit box
(hint) 'Swipe up' or 'Swipe down' to adjust. Double-tap to activate.. Double-tap and hold to long press.
3. Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Quantity (UIKit), Decrement, Button" and "Quantity (UIKit), Increment, Button" for a `UIStepper`
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Quantity: 2, Decrement 2, Button" and "Quantity: 2, Increment 2, Button" for a `Stepper`; VoiceOver exposes it as two buttons, not an adjustable
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Quantity 2, adjustable, Swipe up or down with one finger to adjust the value." for a custom element with `.accessibilityAdjustableAction`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "1, button", "2, edit box", "3, button" for a `NumberPicker`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "2, slider" for a row with `Role.ValuePicker`, then its parts "Quantity", "Dash, button", "2", "+, button"; the value picker role is spoken as slider
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "2 Insertion at beginning of text. Quantity incrementable number field"

---

Sources and index: [Appt accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value), [Roles](../roles.md)
