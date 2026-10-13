# `aria-busy`

**On the web:** Marks a region as loading so a screen reader can wait or say busy.

A web screen reader said: "Loading results region busy"

**In short:** A busy region. Nothing native; say it in the text.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Say it in the text, announce when done.** Show "Loading" as visible text in the region and post `UIAccessibility.post(notification: .announcement, argument: "Results loaded")` when the content arrives. The `.updatesFrequently` trait adds nothing audible on its own.

Docs: [UIAccessibility.post](https://developer.apple.com/documentation/uikit/uiaccessibility/post(notification:argument:)), [UIAccessibility.Notification.announcement](https://developer.apple.com/documentation/uikit/uiaccessibility/notification/announcement), [UIAccessibilityTraits.updatesFrequently](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/updatesfrequently)

#### SwiftUI

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Say it in the text, announce when done.** Show "Loading" as visible text and post `AccessibilityNotification.Announcement("Results loaded").post()` when the content arrives.

Docs: [AccessibilityNotification.Announcement](https://developer.apple.com/documentation/accessibility/accessibilitynotification/announcement)

What the user hears with VoiceOver: "Loading results"

### Android

#### Android Views

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use a polite live region.** Set `ViewCompat.setAccessibilityLiveRegion(view, ACCESSIBILITY_LIVE_REGION_POLITE)` on a text view that reads "Loading" and then the result; TalkBack announces each change.

Docs: [ViewCompat.setAccessibilityLiveRegion](https://developer.android.com/reference/androidx/core/view/ViewCompat#setAccessibilityLiveRegion(android.view.View,int))

#### Jetpack Compose

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use a polite live region.** Give a `Text` `Modifier.semantics { liveRegion = LiveRegionMode.Polite; contentDescription = text }` and change its text from "Loading" to the result.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [LiveRegionMode](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/LiveRegionMode)

What the user hears with TalkBack: "Loading results"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Visible text plus the busy state.** Show "Loading" as text and add `accessibilityState={{ busy: true }}`; iOS reads "busy" as value text, Android nothing extra.

Docs: [accessibilityState](https://reactnative.dev/docs/accessibility#accessibilitystate)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Say it in the text.** Show "Loading" as visible text and announce the result with `SemanticsService.sendAnnouncement`. The loading-spinner role reaches only the web.

Docs: [SemanticsService.sendAnnouncement](https://api.flutter.dev/flutter/semantics/SemanticsService/sendAnnouncement.html)

## Why

The web says "Loading results website region busy". iOS read "Loading results" with the updates-frequently trait adding nothing audible; Android read the text alone. React Native's state is appended to the iOS value as "busy". The only reliable signal is the visible text or an announcement.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Weak | Weak | Partial | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 11 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 11. aria-busy
A region marked busy while it loads.
Results website region busy region
Loading results website region busy
end of Results website region busy region
end of 11. aria-busy region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
11. aria-busy, Heading.
No API; updates Frequently trait as the nearest thing
Loading results
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
11. aria-busy. Heading
No API on either
Loading results
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Loading results"; the `.updatesFrequently` trait added nothing audible
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Loading results", nothing more
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Loading results website region busy"

---

Sources and index: [States and properties](../states-and-properties.md)
