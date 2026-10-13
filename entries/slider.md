# `slider`

**On the web:** A control for choosing a value in a range by moving along it.

A web screen reader said: "60 Brightness slider"

**In short:** A slider. Exact everywhere.

## What to ask for

### iOS

- **UIKit: Yes, and it sounds the same.** Use `UISlider`, or the `.adjustable` trait with increment and decrement on a custom view. API: `.adjustable` trait + `accessibilityValue` + `accessibilityIncrement()` / `Decrement()`; `UISlider` sets it.
- **SwiftUI: Yes, and it sounds the same.** Use `Slider`. API: `Slider`; `.accessibilityAdjustableAction {}` on anything else.

What the user hears with VoiceOver: "Brightness, 60 per cent, adjustable"

### Android

- **Android Views: Yes, and it sounds the same.** Use `SeekBar`. API: `className = SeekBar::class.java.name` + `setRangeInfo()` + `ACTION_SET_PROGRESS`.
- **Jetpack Compose: Yes, and it sounds the same.** Use `Slider`. API: `Slider`; `Modifier.progressSemantics(value, range)` + `semantics { setProgress {} }`.

What the user hears with TalkBack: "60 per cent, Brightness, slider"

### React Native

- **React Native: Yes, and it sounds the same.** Use `accessibilityRole="adjustable"` with `accessibilityValue` and increment and decrement actions. `role="slider"` gets no iOS trait. API: `accessibilityRole="adjustable"` (`role="slider"` gets no iOS trait) + `accessibilityValue={{ min, max, now }}` + `accessibilityActions` increment / decrement.

### Flutter

- **Flutter: Yes, and it sounds the same.** Set `slider: true` with `value:`, `onIncrease` and `onDecrease`. API: `Semantics(slider: true, value:)` + `onIncrease` / `onDecrease`; iOS `.adjustable`, Android `SeekBar`.

## Why

Every platform said the value, the name and either "slider" or "adjustable", with the adjust gesture. Minimum and maximum are not spoken anywhere.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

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

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Brightness (UIKit), 60%, adjustable, Swipe up or down with one finger to adjust the value." for a `UISlider`
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Brightness, 60 per cent, adjustable, Swipe up or down with one finger to adjust the value."
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "60%, Brightness (Views), slider"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "60 per cent, Brightness, slider" with "Swipe up or swipe down to adjust"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "60 Brightness slider"

---

Sources and index: [Appt accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value), [Roles](../roles.md)
