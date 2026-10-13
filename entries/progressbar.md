# `progressbar`

**On the web:** Shows how far a task has got, or that it is running with no known end.

A web screen reader said: "Upload 70% progress indicator"

**In short:** A progress bar. Role spoken on Android and the web, not on iOS.

## What to ask for

### iOS

- **UIKit: Yes, with a difference.** Use `UIProgressView`, and put "progress" in the label, since no role is spoken. API: `UIProgressView` announces "progress indicator"; `.updatesFrequently` trait + value for custom.
- **SwiftUI: Yes, with a difference.** Use `ProgressView`, and name it so the label carries the meaning. API: `ProgressView`, spoken as label and value with no role word.

What the user hears with VoiceOver: "Upload, 70 per cent, with no role word"

### Android

- **Android Views: Yes, and it sounds the same.** Use `ProgressBar`, or the `ProgressBar` class name with range info. API: `className = ProgressBar::class.java.name` + `setRangeInfo()`.
- **Jetpack Compose: Yes, and it sounds the same.** Use `LinearProgressIndicator`; `progressSemantics()` with no value for indeterminate. API: `Modifier.progressSemantics(value)`; `progressSemantics()` with no value for indeterminate.

What the user hears with TalkBack: "70 per cent, Upload, progress bar"

### React Native

- **React Native: Yes, with a difference.** Use `accessibilityRole="progressbar"` with `accessibilityValue`; iOS gets the updates-frequently trait and "progress bar" as value text. API: `role="progressbar"` / `accessibilityRole="progressbar"` + `accessibilityValue`; on iOS this is the updates-frequently trait plus "progress bar" as value text.

### Flutter

- **Flutter: Yes, with a difference.** Use `SemanticsRole.progressBar`; Android gets the role, iOS only the value. API: `SemanticsRole.progressBar`; Android `ProgressBar` class; iOS the value string only.

## Why

The web says "70% progress indicator" and "indeterminate progress indicator". Android said "progress bar" for determinate and indeterminate alike, "In progress, Working, progress bar". iOS spoke only the label and value, "Upload, 70 per cent" and "Working.", for both SwiftUI's `ProgressView` and `UIProgressView`.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Exact | Exact | Partial | Partial | **Partial** |

## Screen reader output

Verbatim from the saved runs, section 31 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 31. progressbar
Upload
Upload 70% progress indicator
Working
Working indeterminate progress indicator
end of 31. progressbar region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
31. progressbar, Heading.
Upload, 70 per cent
A11y probe, Heading.
Working.
UlKit: UlProgress View
Upload (UlKit), 70%
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
31. progressbar. Heading
70 per cent.. Upload. Progress bar
In progress. Working. Progress bar
70%. Upload (Views). Progress bar
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Upload (UIKit), 70%" for a `UIProgressView`, no role word
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Upload, 70 per cent" and, indeterminate, "Working."; no role word at all
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "70%, Upload (Views), progress bar"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "70 per cent, Upload, progress bar"; indeterminate "In progress, Working, progress bar"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Upload 70% progress indicator"; "Working indeterminate progress indicator"

---

Sources and index: [Appt accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value), [Roles](../roles.md)
