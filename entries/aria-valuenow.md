# `aria-valuenow` / `valuemin` / `valuemax` / `valuetext`

A range value. Exact on Android, value text on iOS.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Exact | Exact | Partial | Partial | **Partial** |

## What the tests show

All three spoke the value and the role: "40 percent Volume slider" on the web, "Volume 40 percent, adjustable" on iOS, "40 percent, Volume, slider" on Compose. iOS carries only the current value as text; minimum and maximum are never spoken, and the adjust gesture is announced instead of a range. Android's range info is a real property, and on its own it makes TalkBack call a text view a progress bar.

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

## UIKit

**Rating: Partial.** Add the `.adjustable` trait, keep `accessibilityValue` as text, and implement `accessibilityIncrement()` and `accessibilityDecrement()`.

API: `.adjustable` trait + `accessibilityValue` + `accessibilityIncrement()` / `Decrement()` (value + action)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Volume, 40 percent, adjustable, Swipe up or down with one finger to adjust the value." for the `.adjustable` trait with increment and decrement

## SwiftUI

**Rating: Partial.** Use `Slider`, or `.accessibilityValue()` plus `.accessibilityAdjustableAction {}` on a custom control.

API: `.accessibilityValue()` + `.accessibilityAdjustableAction {}` (value + action)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Volume 40 percent, adjustable, Swipe up or down with one finger to adjust the value."

## Android Views

**Rating: Exact.** Use `SeekBar`, or `setRangeInfo()` on a custom node with `ACTION_SET_PROGRESS`.

API: `setRangeInfo(RangeInfoCompat)` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "40.0 per cent, Volume, progress bar" for a `TextView` given only `setRangeInfo()`; range info alone makes TalkBack call it a progress bar

## Jetpack Compose

**Rating: Exact.** Use `Slider`, or `Modifier.progressSemantics(value, range)` with `semantics { setProgress {} }`.

API: `Modifier.progressSemantics(value, range)` or `semantics { progressBarRangeInfo }`; `setProgress` action (state + action)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "40 percent, Volume, slider" with the hint "Swipe up or swipe down to adjust" for `progressSemantics` + `setProgress`

## React Native

**Rating: Partial.** Use `accessibilityValue={{ min, max, now, text }}` with `accessibilityRole="adjustable"`; on iOS it becomes the value string.

API: `aria-valuenow` etc. / `accessibilityValue={{ min, max, now, text }}` (state)

## Flutter

**Rating: Partial.** Use `Semantics(value:, increasedValue:, decreasedValue:)` with `onIncrease` and `onDecrease`; iOS gets adjustable, Android a seek bar without range info.

API: `Semantics(value:, increasedValue:, decreasedValue:)` + `onIncrease` / `onDecrease`; iOS `.adjustable` + value string, Android `SeekBar` class, no range info (value + action)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "40 percent Volume slider"

---

Sources and index: [Appt accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value), [States and properties](../states-and-properties.md)
