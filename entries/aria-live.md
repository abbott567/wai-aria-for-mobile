# `aria-live` (+ `aria-atomic`, `aria-relevant`)

**On the web:** A region whose changes are announced without moving focus, politely or assertively.

A web screen reader said: "1 items in basket, announced at once"

**In short:** Announcing a change without moving focus. Real regions on Android; announcements on iOS.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Announce the change.** When the content changes, post `UIAccessibility.post(notification: .announcement, argument: newText)`. For polite behaviour, pass an `NSAttributedString` with `accessibilitySpeechQueueAnnouncement: true` so it waits for current speech. VoiceOver announces the text without moving focus. Do not post it synchronously inside the button's action: on iOS 26 that announcement reached the Caption Panel but was never spoken. Post it once the change has landed, a moment after the tap, for example from the code that finishes the update.

Docs: [UIAccessibility.post](https://developer.apple.com/documentation/uikit/uiaccessibility/post(notification:argument:)), [UIAccessibility.Notification.announcement](https://developer.apple.com/documentation/uikit/uiaccessibility/notification/announcement), [NSAttributedString.Key.accessibilitySpeechQueueAnnouncement](https://developer.apple.com/documentation/foundation/nsattributedstring/key/accessibilityspeechqueueannouncement)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Announce the change.** When the content changes, post `AccessibilityNotification.Announcement(text).post()`. Use an `AttributedString` with `accessibilitySpeechAnnouncementPriority = .low` for polite and `.high` for assertive. Do not post it synchronously inside the button's action: on iOS 27 a low-priority announcement posted there was lost under VoiceOver's own re-reading of the button. Post it once the change has landed, a moment after the tap, for example from the code that finishes the update.

Docs: [AccessibilityNotification.Announcement](https://developer.apple.com/documentation/accessibility/accessibilitynotification/announcement), [accessibilitySpeechAnnouncementPriority](https://developer.apple.com/documentation/foundation/attributescopes/accessibilityattributes/accessibilityspeechannouncementpriority)

What the user hears with VoiceOver: "Add item, then 1 items in basket a moment later, without focus moving"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Make the view a live region.** Call `ViewCompat.setAccessibilityLiveRegion(view, ACCESSIBILITY_LIVE_REGION_POLITE)` (or `ASSERTIVE`) on the view whose text changes. TalkBack announces each change without moving focus.

Docs: [ViewCompat.setAccessibilityLiveRegion](https://developer.android.com/reference/androidx/core/view/ViewCompat#setAccessibilityLiveRegion(android.view.View,int))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Make the composable a live region.** Add `Modifier.semantics { liveRegion = LiveRegionMode.Polite; contentDescription = text }` to the `Text`, with the content description set to the same string, because a text change on its own does not trigger the announcement. Use `LiveRegionMode.Assertive` to interrupt.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [LiveRegionMode](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/LiveRegionMode)

What the user hears with TalkBack: "1 items in basket, announced at once"

### React Native

#### React Native

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Live region on Android, announcement on iOS.** Add `accessibilityLiveRegion="polite"` (or `"assertive"`) to the view for Android, and call `AccessibilityInfo.announceForAccessibility(text)` when the content changes for iOS.

Docs: [accessibilityLiveRegion](https://reactnative.dev/docs/accessibility#accessibilityliveregion-android), [AccessibilityInfo.announceForAccessibility](https://reactnative.dev/docs/accessibilityinfo#announceforaccessibility)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Mark it a live region.** Pass `liveRegion: true` to the `Semantics`; Android gets a polite region and iOS an announcement when the label changes. For a one-off message use `SemanticsService.sendAnnouncement`.

Docs: [SemanticsProperties.liveRegion](https://api.flutter.dev/flutter/semantics/SemanticsProperties/liveRegion.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html), [SemanticsService.sendAnnouncement](https://api.flutter.dev/flutter/semantics/SemanticsService/sendAnnouncement.html)

## Why

Every platform announced the basket count after the button, without focus moving: "1 items in basket" on the web, iOS and Android. Android has real live regions in both Views and Compose, though Compose needs the content description set as well as the text to fire. iOS is imperative: the app posts an announcement, and iOS 17's priority levels are the nearest thing to polite and assertive. On iOS the announcement has to be posted a moment after the tap: posted inside the button's action it was swallowed by VoiceOver's own re-reading of the button, in both UIKit and SwiftUI. Flutter's Android live region is polite only. By ear on 18 Nov 2026 both iOS announcements felt the same as the web region, so UIKit and SwiftUI are rated as working like the web; the entry rating stays at workaround because of React Native and Flutter.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Weak | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 13 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 13. aria-live
A button that updates a polite live region.
Add item button
0 items in basket
end of 13. aria-live region
[activation run on "Add item"]
[focused] Add item button
[activated] 1 items in basket
[moved away and back] Add item button
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
13. aria-live, Heading
Add item, Button
O items in basket
Add item (UlKit), Button
[activation run on "Add item"]
[focused] Add item, Button
[activated] 1 items in basket
[moved away and back] 1 items in basket
[activation run on "Add item (UIKit)"]
[focused] Add item (UlKit)., Button
[activated] Add item (UlKit), Button
[moved away and back] Add item (UlKit), Button
[activation run on "Announce (UIKit)"]
[focused] Announce (UlKit), Button
[activated] Announce (UlKit), Button
[moved away and back] Announce (UlKit), Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
13. aria-live. Heading
(hint) Double-tap to activate.
Add item. Button
0 items in basket
(hint) Double-tap to activate.
ADD ITEM (VIEWS). Button
0 items in basket (Views)
[activation run on "Add item"]
[focused] Add item. Button
[activated] 1 items in basket=5
[moved away] Selected. Home. Button
[back] (hint) Double-tap to activate.
Add item. Button
[activation run on "Add item (Views)"]
[focused] ADD ITEM (VIEWS). Button
[activated] 1 items in basket (Views)=5
[moved away] Selected. Home. Button
[back] (hint) Double-tap to activate.
ADD ITEM (VIEWS). Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, by ear with the Caption Panel, rebuilt probe: nothing spoken after a double tap on Add item (UIKit); VoiceOver clicked, and the Caption Panel showed the announcement text, but it was not voiced. The announcement was posted synchronously inside the button's action with `accessibilitySpeechQueueAnnouncement`. The probe now posts it one second after the tap; to be heard again
- **UIKit:** iPhone 16e, iOS 27.0.1, VoiceOver, 18 Nov 2026, by ear with the Caption Panel, rebuilt probe: VoiceOver would not land on "Add item (UIKit)" at all, so the announcement could not be tried; the label beside it read "0 items in basket, UI Kit". The button and label were arranged in a vertical `UIStackView` inside one hosted view. The probe now hosts them as two separate views; to be heard again
- **UIKit:** iPhone 16e, iOS 27.0.1, VoiceOver, 18 Nov 2026, by ear with the Caption Panel, probe rebuilt with the button and label as separate hosted views: on focus "Add item (UIKit), button"; after a double tap "Add item (UIKit)" was re-read, then "1 items in basket (UIKit)" was spoken without focus moving; a second tap gave "2 items in basket (UIKit)"; the label read the new count
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Add item was followed by "1 items in basket" from `AccessibilityNotification.Announcement` at low priority
- **SwiftUI:** iPhone 16e, iOS 27.0.1, VoiceOver, 18 Nov 2026, by ear with the Caption Panel, rebuilt probe: on focus "Add item, button"; after a double tap VoiceOver re-read "Add item" and the new count was not spoken, though the text below changed; focusing that text read "1 items in basket". The announcement was posted synchronously inside the button's action at low priority. The probe now posts it one second after the tap; to be heard again
- **SwiftUI:** iPhone 16e, iOS 27.0.1, VoiceOver, 18 Nov 2026, by ear with the Caption Panel, probe rebuilt to post one second after the tap: on focus "Add item, button"; after a double tap "Add item" was re-read, then "1 items in basket" was spoken without focus moving; a second tap gave "Add item", then "2 items in basket"; focusing the text read the new count
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: activating Add item (Views) was followed at once by "1 items in basket (Views)" from a polite live region on a `TextView`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: focusing the region read "0 items in basket"; clicking Add item was followed at once by "1 items in basket" with no focus change, for `liveRegion = Polite` plus the `contentDescription` workaround
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Add item button", then "0 items in basket" on the region itself
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after activating Add item, "1 items in basket" at once

---

Sources and index: [Appt accessibility-live-region](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-live-region), [States and properties](../states-and-properties.md)
