# `alert` / `status`

**On the web:** A message announced at once (alert) or when convenient (status), without moving focus.

A web screen reader said: "Connection lost, announced at once"

**In short:** Alerts and status messages. Live regions on Android, announcements on iOS.

## What to ask for

### iOS

- **UIKit: Only by a workaround.** Post `UIAccessibility.post(notification: .announcement, argument:)` with the message. API: none; `UIAccessibility.post(notification: .announcement)`.
- **SwiftUI: Only by a workaround.** Post `AccessibilityNotification.Announcement`, `.high` priority for an alert and `.low` for a status. API: `AccessibilityNotification.Announcement("...").post()` (iOS 17+), with `accessibilitySpeechAnnouncementPriority` `.high` for alert and `.low` for status.

What the user hears with VoiceOver: "Connection lost, announced at once"

### Android

- **Android Views: Yes, and it sounds the same.** Set `setAccessibilityLiveRegion(ASSERTIVE)` for an alert and `POLITE` for a status on the view whose text changes. API: `setAccessibilityLiveRegion(ASSERTIVE)` for alert, `POLITE` for status; `announceForAccessibility()`.
- **Jetpack Compose: Yes, and it sounds the same.** Use `semantics { liveRegion = LiveRegionMode.Assertive }` or `.Polite`, with `contentDescription` set to the same text. API: `semantics { liveRegion = LiveRegionMode.Assertive }` / `.Polite`.

What the user hears with TalkBack: "Connection lost, announced at once"

### React Native

- **React Native: Only by a workaround.** Use `accessibilityLiveRegion` on Android and `AccessibilityInfo.announceForAccessibility` on iOS. API: `role="alert"` / `accessibilityRole="alert"`, spoken as "alert" value text on iOS; `role="status"` accepted, nothing on iOS; `accessibilityLiveRegion` Android only; `AccessibilityInfo.announceForAccessibility()`.

### Flutter

- **Flutter: Only by a workaround.** Set `liveRegion: true` for a polite region, or `SemanticsService.sendAnnouncement` for a one-off. API: `SemanticsRole.alert` / `.status` exist; neither mobile bridge reads them; `liveRegion: true` (polite only) or `SemanticsService.sendAnnouncement()`.

## Why

Every platform announced the new message at once: "Saved" and "Connection lost" on the web, iOS and Android. Android has polite and assertive live regions; iOS has announcements with a priority level; nothing says alert or status as a role.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Exact | Exact | Weak | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 39 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 39. alert and status
Save draft button
Break connection button
end of 39. alert and status region
[activation run on "Save draft"]
[focused] Save draft button
[activated] Saved at 17:53:03
[moved away and back] Save draft button
[activation run on "Break connection"]
[focused] Break connection button
[activated] Connection lost
[moved away and back] Break connection button
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
status, Heading 39. alert slash
No roles; announcements with high and low priority
Save draft, Button
Break connection, Button
A11y probe, Heading.
[activation run on "Save draft"]
[focused] Save draft, Button
[activated] Saved
[moved away and back] Saved
[activation run on "Break connection"]
[focused] Break connection, Button
[activated] Connection lost
[moved away and back] Connection lost
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
39. alert / status. Heading
liveRegion Polite for status, Assertive for alert
(hint) Double-tap to activate.
Save draft. Button
(hint) Double-tap to activate.
Break connection. Button
[activation run on "Save draft"]
[focused] Save draft. Button
[activated] Saved at 13728
[moved away] 39. alert / status. Heading
[back] (hint) Double-tap to activate.
Save draft. Button
[activation run on "Break connection"]
[focused] Break connection. Button
[activated] Connection lost
[moved away] 39. alert / status. Heading
[back] (hint) Double-tap to activate.
Break connection. Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Save draft was followed at once by "Saved" (low priority) and Break connection by "Connection lost" (high priority)
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: clicking Save draft was followed at once by "Saved at 13728" from the Polite region, and Break connection by "Connection lost" from the Assertive one
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Save draft button", "Break connection button"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after Save draft, "Saved at 17:53:03" at once from the status role; after Break connection, "Connection lost" from the alert role

---

Sources and index: [Appt accessibility-announcement](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-announcement), [Roles](../roles.md)
