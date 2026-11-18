# `alert` / `status`

**On the web:** A message announced at once (alert) or when convenient (status), without moving focus.

A web screen reader said: "Connection lost, announced at once"

**In short:** Alerts and status messages. Live regions on Android, announcements on iOS.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Post an announcement.** Post `UIAccessibility.post(notification: .announcement, argument: message)` when the message appears. VoiceOver speaks it without moving focus. Do not post it synchronously inside the button's action: on iOS 26 that announcement reached the Caption Panel but was never spoken. Post it once the message is on screen, a moment after the tap.

Docs: [UIAccessibility.post](https://developer.apple.com/documentation/uikit/uiaccessibility/post(notification:argument:)), [UIAccessibility.Notification.announcement](https://developer.apple.com/documentation/uikit/uiaccessibility/notification/announcement)

#### SwiftUI

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Post an announcement with a priority.** Post `AccessibilityNotification.Announcement(message).post()`, with `accessibilitySpeechAnnouncementPriority = .high` on the `AttributedString` for an alert and `.low` for a status.

Docs: [AccessibilityNotification.Announcement](https://developer.apple.com/documentation/accessibility/accessibilitynotification/announcement), [accessibilitySpeechAnnouncementPriority](https://developer.apple.com/documentation/foundation/attributescopes/accessibilityattributes/accessibilityspeechannouncementpriority)

What the user hears with VoiceOver: "Connection lost, announced at once"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Live region on the message view.** Set `ViewCompat.setAccessibilityLiveRegion` to `ASSERTIVE` for an alert or `POLITE` for a status on the view whose text changes.

Docs: [ViewCompat.setAccessibilityLiveRegion](https://developer.android.com/reference/androidx/core/view/ViewCompat#setAccessibilityLiveRegion(android.view.View,int))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Live region on the message text.** Add `Modifier.semantics { liveRegion = LiveRegionMode.Assertive }` (or `.Polite`) with `contentDescription` set to the same text.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [LiveRegionMode](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/LiveRegionMode)

What the user hears with TalkBack: "Connection lost, announced at once"

### React Native

#### React Native

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Live region on Android, announcement on iOS.** Set `accessibilityLiveRegion` on the message view for Android and call `AccessibilityInfo.announceForAccessibility` for iOS.

Docs: [accessibilityLiveRegion](https://reactnative.dev/docs/accessibility#accessibilityliveregion-android), [AccessibilityInfo.announceForAccessibility](https://reactnative.dev/docs/accessibilityinfo#announceforaccessibility)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Live region or announcement.** Pass `liveRegion: true` for a polite region, or call `SemanticsService.sendAnnouncement` for a one-off message.

Docs: [SemanticsProperties.liveRegion](https://api.flutter.dev/flutter/semantics/SemanticsProperties/liveRegion.html), [SemanticsService.sendAnnouncement](https://api.flutter.dev/flutter/semantics/SemanticsService/sendAnnouncement.html)

## Why

Every platform announced the new message at once: "Saved" and "Connection lost" on the web, iOS and Android. Android has polite and assertive live regions; iOS has announcements with a priority level; nothing says alert or status as a role.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Exact | Exact | Weak | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 39 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 39. alert and status
Save draft button
Break connection button
end of 39. alert and status region
[activation run on "Save draft"]
[focused] Save draft button
[activated] Saved at 17:22:18
[moved away and back] Save draft button
[activation run on "Break connection"]
[focused] Break connection button
[activated] Connection lost
[moved away and back] Break connection button
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
status, Heading 39. alert slash
Save draft, Button
Break connection, Button
A11y probe, Heading.
Break connection (UlKit), Button
[activation run on "Save draft"]
[focused] Save draft, Button
[activated] Saved
[moved away and back] Saved
[activation run on "Break connection"]
[focused] Break connection, Button
[activated] Connection lost
[moved away and back] Connection lost
[activation run on "Break connection (UIKit)"]
[focused] Break connection (UlKit), Button
[activated] Break connection (UlKit), Button
[moved away and back] Break connection (UlKit), Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
39. alert / status. Heading
(hint) Double-tap to activate.
Save draft. Button
(hint) Double-tap to activate.
Break connection. Button
(hint) Double-tap to activate.
SAVE DRAFT (VIEWS). Button
(hint) Double-tap to activate.
BREAK CONNECTION (VIEWS). Button
[activation run on "Save draft"]
[focused] Save draft. Button
[activated] Saved at 46924
[moved away] 36. tablist / tab / tabpanel. Heading
[back] (hint) Double-tap to activate.
Save draft. Button
[activation run on "Break connection"]
[focused] Break connection. Button
[activated] Connection lost
[moved away] 36. tablist / tab / tabpanel. Heading
[back] (hint) Double-tap to activate.
Break connection. Button
[activation run on "Save draft (Views)"]
[focused] SAVE DRAFT (VIEWS). Button
[activated] Saved (Views)=5
[moved away] 36. tablist / tab / tabpanel. Heading
[back] (hint) Double-tap to activate.
SAVE DRAFT (VIEWS). Button
[activation run on "Break connection (Views)"]
[focused] BREAK CONNECTION (VIEWS). Button
[activated] Connection lost (Views)=5
[moved away] 36. tablist / tab / tabpanel. Heading
[back] (hint) Double-tap to activate.
BREAK CONNECTION (VIEWS). Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, by ear with the Caption Panel, rebuilt probe: nothing spoken after a double tap on Break connection (UIKit); the Caption Panel showed "Connection lost" but it was not voiced, for a plain `.announcement` posted synchronously inside the button's action. The probe now shows the text and posts the announcement one second after the tap; to be heard again
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Save draft was followed at once by "Saved" (low priority) and Break connection by "Connection lost" (high priority)
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: activating Save draft (Views) was followed at once by "Saved (Views)" from a polite region, and Break connection (Views) by "Connection lost (Views)" from an assertive one
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: clicking Save draft was followed at once by "Saved at 13728" from the Polite region, and Break connection by "Connection lost" from the Assertive one
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Save draft button", "Break connection button"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after Save draft, "Saved at 17:53:03" at once from the status role; after Break connection, "Connection lost" from the alert role

---

Sources and index: [Appt accessibility-announcement](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-announcement), [Roles](../roles.md)
