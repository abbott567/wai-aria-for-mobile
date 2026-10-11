# `progressbar`

A progress bar. Role spoken on Android and the web, not on iOS.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Exact | Exact | Partial | Partial | **Partial** |

## What the tests show

The web says "70% progress indicator" and "indeterminate progress indicator". Android said "progress bar" for determinate and indeterminate alike, "In progress, Working, progress bar". iOS spoke only the label and value, "Upload, 70 per cent" and "Working.", for both SwiftUI's `ProgressView` and `UIProgressView`.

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

## UIKit

**Rating: Partial.** Use `UIProgressView`, and put "progress" in the label, since no role is spoken.

API: `UIProgressView` announces "progress indicator"; `.updatesFrequently` trait + value for custom (state / value)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Upload (UIKit), 70%" for a `UIProgressView`, no role word

## SwiftUI

**Rating: Partial.** Use `ProgressView`, and name it so the label carries the meaning.

API: `ProgressView`, spoken as label and value with no role word (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Upload, 70 per cent" and, indeterminate, "Working."; no role word at all

## Android Views

**Rating: Exact.** Use `ProgressBar`, or the `ProgressBar` class name with range info.

API: `className = ProgressBar::class.java.name` + `setRangeInfo()` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "70%, Upload (Views), progress bar"

## Jetpack Compose

**Rating: Exact.** Use `LinearProgressIndicator`; `progressSemantics()` with no value for indeterminate.

API: `Modifier.progressSemantics(value)`; `progressSemantics()` with no value for indeterminate (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "70 per cent, Upload, progress bar"; indeterminate "In progress, Working, progress bar"

## React Native

**Rating: Partial.** Use `accessibilityRole="progressbar"` with `accessibilityValue`; iOS gets the updates-frequently trait and "progress bar" as value text.

API: `role="progressbar"` / `accessibilityRole="progressbar"` + `accessibilityValue`; on iOS this is the updates-frequently trait plus "progress bar" as value text (state / value)

## Flutter

**Rating: Partial.** Use `SemanticsRole.progressBar`; Android gets the role, iOS only the value.

API: `SemanticsRole.progressBar`; Android `ProgressBar` class; iOS the value string only (state / value)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Upload 70% progress indicator"; "Working indeterminate progress indicator"

---

Sources and index: [Appt accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value), [Roles](../roles.md)
