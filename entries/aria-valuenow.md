# `aria-valuenow` / `valuemin` / `valuemax` / `valuetext`

**On the web:** The current, minimum and maximum value of a slider or similar, with optional text for the value.

A web screen reader said: "40 percent Volume slider"

**In short:** A range value. Exact on Android, value text on iOS.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Adjustable trait with increment and decrement.** Add the `.adjustable` trait, set `accessibilityValue` to the current value as text, for example "40 percent", and override `accessibilityIncrement()` and `accessibilityDecrement()` to change it. VoiceOver reads "Volume, 40 percent, adjustable" and swipes up and down adjust it. Minimum and maximum are never spoken; put them in the label if they matter.

Docs: [UIAccessibilityTraits.adjustable](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/adjustable), [accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue), [accessibilityIncrement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityincrement()), [accessibilityDecrement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitydecrement())

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use Slider.** Use `Slider`, which does this itself.

Docs: [Slider](https://developer.apple.com/documentation/swiftui/slider)

**Custom adjustable.** On a custom control add `.accessibilityValue("40 percent")` and `.accessibilityAdjustableAction { direction in ... }`.

Docs: [accessibilityValue](https://developer.apple.com/documentation/swiftui/view/accessibilityvalue(_:)), [accessibilityAdjustableAction](https://developer.apple.com/documentation/swiftui/view/accessibilityadjustableaction(_:))

What the user hears with VoiceOver: "Volume, 40 percent, adjustable"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use SeekBar.** Use a `SeekBar`, which reports the range.

Docs: [SeekBar](https://developer.android.com/reference/android/widget/SeekBar)

**Custom node.** On a custom node set `rangeInfo` to a `RangeInfoCompat` with min, max and current, and handle `ACTION_SET_PROGRESS`. TalkBack reads the value and the role.

Docs: [AccessibilityNodeInfoCompat.setRangeInfo](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setRangeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat.RangeInfoCompat)), [RangeInfoCompat](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat.RangeInfoCompat)

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use Slider.** Use `Slider`.

Docs: [Slider](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

**Custom control.** Add `Modifier.progressSemantics(value, range)` and `semantics { setProgress { ...; true } }`. TalkBack reads "40 percent, Volume, slider".

Docs: [progressSemantics](https://developer.android.com/reference/kotlin/androidx/compose/foundation/package-summary), [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "40 percent, Volume, slider"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Adjustable with a value.** Set `accessibilityRole="adjustable"` and `accessibilityValue={{ min, max, now, text }}`, with `accessibilityActions` for increment and decrement. On iOS the value becomes a string.

Docs: [accessibilityRole](https://reactnative.dev/docs/accessibility#accessibilityrole), [accessibilityValue](https://reactnative.dev/docs/accessibility#accessibilityvalue), [accessibilityActions](https://reactnative.dev/docs/accessibility#accessibility-actions)

### Flutter

#### Flutter

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Value with increase and decrease.** Pass `value:`, `increasedValue:`, `decreasedValue:`, `onIncrease` and `onDecrease` to `Semantics`. iOS gets adjustable; Android a seek bar without range info.

Docs: [SemanticsProperties.value](https://api.flutter.dev/flutter/semantics/SemanticsProperties/value.html), [SemanticsProperties.increasedValue](https://api.flutter.dev/flutter/semantics/SemanticsProperties/increasedValue.html), [SemanticsProperties.decreasedValue](https://api.flutter.dev/flutter/semantics/SemanticsProperties/decreasedValue.html), [SemanticsProperties.onIncrease](https://api.flutter.dev/flutter/semantics/SemanticsProperties/onIncrease.html), [SemanticsProperties.onDecrease](https://api.flutter.dev/flutter/semantics/SemanticsProperties/onDecrease.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## Why

All three spoke the value and the role: "40 percent Volume slider" on the web, "Volume 40 percent, adjustable" on iOS, "40 percent, Volume, slider" on Compose. iOS carries only the current value as text; minimum and maximum are never spoken, and the adjust gesture is announced instead of a range. Android's range info is a real property, and on its own it makes TalkBack call a text view a progress bar.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Exact | Exact | Partial | Partial | **Partial** |

## Screen reader output

Verbatim from the saved runs, section 15 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 15. aria-valuenow, valuemin, valuemax, valuetext
A custom slider for volume at 40 of 100.
40 percent Volume slider
end of 15. aria-valuenow, valuemin, valuemax, valuetext region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
valuemin slash valuemax slash valuetext, Heading 15. aria-valuenow slash
SwiftUl: accessibility Value plus accessibility Adjustable Action
Volume 40 percent, adjustable, Swipe up or down with one finger to adjust the value.
UIKit: adjustable trait plus accessibility Increment slash Decrement
Volume, 40 percent, adjustable, Swipe up or down with one finger to adjust the value.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
15. aria-valuenow / valuemin / valuemax / valuetext. Heading
Compose: progressSemantics + setProgress. Views: setRangeInfo
(hint) 'Swipe up' or 'Swipe down' to adjust
40 percent. Volume. Slider
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
Error: Enter an email address in the correct format. craig@. Edit box
40.0 per cent. Volume. Progress bar
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Volume, 40 percent, adjustable, Swipe up or down with one finger to adjust the value." for the `.adjustable` trait with increment and decrement
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Volume 40 percent, adjustable, Swipe up or down with one finger to adjust the value."
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "40.0 per cent, Volume, progress bar" for a `TextView` given only `setRangeInfo()`; range info alone makes TalkBack call it a progress bar
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "40 percent, Volume, slider" with the hint "Swipe up or swipe down to adjust" for `progressSemantics` + `setProgress`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "40 percent Volume slider"

---

Sources and index: [Appt accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value), [States and properties](../states-and-properties.md)
