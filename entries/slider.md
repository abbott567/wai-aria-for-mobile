# `slider`

A slider. Exact everywhere.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## What the tests show

Every platform said the value, the name and either "slider" or "adjustable", with the adjust gesture. Minimum and maximum are not spoken anywhere.

## Screen reader output

Verbatim from the saved runs, section 29 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 29. slider
Brightness
60 Brightness slider
end of 29. slider region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
29. slider, Heading.
Brightness, 60 per cent, adjustable, Swipe up or down with one finger to adjust the value.
UlKit: UlSlider
Brightness (UlKit), 60%, adjustable, Swipe up or down with one finger to adjust the value.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
29. slider. Heading
(hint) 'Swipe up' or 'Swipe down' to adjust
60 per cent.. Brightness. Slider
(hint) 'Swipe up' or 'Swipe down' to adjust
60%. Brightness (Views). Slider
```

## UIKit

**Rating: Exact.** Use `UISlider`, or the `.adjustable` trait with increment and decrement on a custom view.

API: `.adjustable` trait + `accessibilityValue` + `accessibilityIncrement()` / `Decrement()`; `UISlider` sets it (state + action)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Brightness (UIKit), 60%, adjustable, Swipe up or down with one finger to adjust the value." for a `UISlider`

## SwiftUI

**Rating: Exact.** Use `Slider`.

API: `Slider`; `.accessibilityAdjustableAction {}` on anything else (state + action)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Brightness, 60 per cent, adjustable, Swipe up or down with one finger to adjust the value."

## Android Views

**Rating: Exact.** Use `SeekBar`.

API: `className = SeekBar::class.java.name` + `setRangeInfo()` + `ACTION_SET_PROGRESS` (state + action)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "60%, Brightness (Views), slider"

## Jetpack Compose

**Rating: Exact.** Use `Slider`.

API: `Slider`; `Modifier.progressSemantics(value, range)` + `semantics { setProgress {} }` (state + action)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "60 per cent, Brightness, slider" with "Swipe up or swipe down to adjust"

## React Native

**Rating: Exact.** Use `accessibilityRole="adjustable"` with `accessibilityValue` and increment and decrement actions. `role="slider"` gets no iOS trait.

API: `accessibilityRole="adjustable"` (`role="slider"` gets no iOS trait) + `accessibilityValue={{ min, max, now }}` + `accessibilityActions` increment / decrement (state + action)

## Flutter

**Rating: Exact.** Set `slider: true` with `value:`, `onIncrease` and `onDecrease`.

API: `Semantics(slider: true, value:)` + `onIncrease` / `onDecrease`; iOS `.adjustable`, Android `SeekBar` (state + action)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "60 Brightness slider"

---

Sources and index: [Appt accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value), [Roles](../roles.md)
