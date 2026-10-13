# `progressbar`

**On the web:** Shows how far a task has got, or that it is running with no known end.

A web screen reader said: "Upload 70% progress indicator"

**In short:** A progress bar. Role spoken on Android and the web, not on iOS.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use UIProgressView with a label that says progress.** Use `UIProgressView` and give it a label such as "Upload progress". VoiceOver reads the label and value, "Upload, 70 per cent", but no role word.

Docs: [UIProgressView](https://developer.apple.com/documentation/uikit/uiprogressview)

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use ProgressView with a label that says progress.** Use `ProgressView("Upload", value:)`. VoiceOver reads "Upload, 70 per cent" and, for an indeterminate one, just the label, with no role word, so let the label carry the meaning.

Docs: [ProgressView](https://developer.apple.com/documentation/swiftui/progressview)

What the user hears with VoiceOver: "Upload, 70 per cent, with no role word"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use ProgressBar.** Use `ProgressBar`; TalkBack reads "70 per cent, Upload, progress bar".

Docs: [ProgressBar](https://developer.android.com/reference/android/widget/ProgressBar)

**Custom node.** Set the node's class name to `android.widget.ProgressBar` with `rangeInfo`.

Docs: [ProgressBar](https://developer.android.com/reference/android/widget/ProgressBar), [AccessibilityNodeInfoCompat.setRangeInfo](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setRangeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat.RangeInfoCompat))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use LinearProgressIndicator.** Use `LinearProgressIndicator(progress = ...)`; TalkBack reads "70 per cent, Upload, progress bar". Without a value it reads "in progress".

Docs: [LinearProgressIndicator](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

What the user hears with TalkBack: "70 per cent, Upload, progress bar"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Progressbar role with a value.** Set `accessibilityRole="progressbar"` and `accessibilityValue`; iOS gets the updates-frequently trait and "progress bar" as value text.

Docs: [accessibilityRole](https://reactnative.dev/docs/accessibility#accessibilityrole), [accessibilityValue](https://reactnative.dev/docs/accessibility#accessibilityvalue)

### Flutter

#### Flutter

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Progress bar role.** Use `SemanticsRole.progressBar`; Android reads the role, iOS only the value.

Docs: [SemanticsRole](https://api.flutter.dev/flutter/dart-ui/SemanticsRole.html)

## Why

The web says "70% progress indicator" and "indeterminate progress indicator". Android said "progress bar" for determinate and indeterminate alike, "In progress, Working, progress bar". iOS spoke only the label and value, "Upload, 70 per cent" and "Working.", for both SwiftUI's `ProgressView` and `UIProgressView`.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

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
Upload progress, 70 per cent
Working.
Upload progress (UlKit), 70%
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
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Upload progress (UIKit), 70%"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Upload, 70 per cent" and, indeterminate, "Working."; no role word at all
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Upload progress, 70 per cent" with the word progress in the label
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "70%, Upload (Views), progress bar"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "70 per cent, Upload, progress bar"; indeterminate "In progress, Working, progress bar"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Upload 70% progress indicator"; "Working indeterminate progress indicator"

---

Sources and index: [Appt accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value), [Roles](../roles.md)
