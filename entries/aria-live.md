# `aria-live` (+ `aria-atomic`, `aria-relevant`)

**On the web:** A region whose changes are announced without moving focus, politely or assertively.

A web screen reader said: "1 items in basket, announced at once"

**In short:** Announcing a change without moving focus. Real regions on Android; announcements on iOS.

## What to ask for

### iOS

- **UIKit: Only by a workaround.** Post `UIAccessibility.post(notification: .announcement, argument:)` when the content changes; use a queued announcement attribute for polite behaviour. API: none; `UIAccessibility.post(notification: .announcement)`; `accessibilitySpeechQueueAnnouncement` for polite.
- **SwiftUI: Only by a workaround.** Post `AccessibilityNotification.Announcement` on change, with `accessibilitySpeechAnnouncementPriority` `.low` for polite and `.high` for assertive. API: `.updatesFrequently` trait for a focused element; otherwise `AccessibilityNotification.Announcement("...").post()` with `accessibilitySpeechAnnouncementPriority` `.high` / `.low` as the nearest thing to assertive / polite (iOS 17+); `accessibilitySpeechQueueAnnouncement` before that.

What the user hears with VoiceOver: "1 items in basket, announced at once"

### Android

- **Android Views: Yes, and it sounds the same.** Set `setAccessibilityLiveRegion(POLITE)` or `ASSERTIVE` on the view whose text changes. API: `setAccessibilityLiveRegion(POLITE / ASSERTIVE)`.
- **Jetpack Compose: Yes, and it sounds the same.** Add `semantics { liveRegion = LiveRegionMode.Polite }` and set `contentDescription` to the same text, otherwise a text change alone does not announce. API: `semantics { liveRegion = LiveRegionMode.Polite }`.

What the user hears with TalkBack: "1 items in basket, announced at once"

### React Native

- **React Native: Only by a workaround.** Use `accessibilityLiveRegion` on Android and `AccessibilityInfo.announceForAccessibility` on iOS. API: `aria-live` / `accessibilityLiveRegion`, Android only.

### Flutter

- **Flutter: Only by a workaround.** Set `liveRegion: true` on the `Semantics`; Android gets a polite region, iOS gets an announcement on label change. Use `SemanticsService.sendAnnouncement` for one-off messages. API: `Semantics(liveRegion: true)`; Android live region, polite only; iOS `.updatesFrequently` plus an announcement when the label changes; `SemanticsService.sendAnnouncement()` for one-off messages (`announce()` is deprecated since 3.35, and Google deprecates announcement events on Android).

## Why

Every platform announced the basket count at once after the button, without focus moving: "1 items in basket" on the web, iOS and Android. Android has real live regions in both Views and Compose, though Compose needs the content description set as well as the text to fire. iOS is imperative: the app posts an announcement, and iOS 17's priority levels are the nearest thing to polite and assertive. Flutter's Android live region is polite only.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Exact | Exact | Weak | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 13 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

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

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
13. aria-live, Heading
Accessibility Notification.Announcement on change, polite priority
Add item, Button
O items in basket
UlKit: UIAccessibility.post(announcement)
Announce (UlKit), Button
[activation run on "Add item"]
[focused] Add item, Button
[activated] 1 items in basket
[moved away and back] 1 items in basket
[activation run on "Announce (UIKit)"]
[focused] Announce (UlKit), Button
[activated] Announce (UlKit), Button
[moved away and back] Announce (UlKit), Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
13. aria-live. Heading
Compose: liveRegion Polite (+ contentDescription workaround). Views: setAccessibilityLiveRegion
(hint) Double-tap to activate.
Add item. Button
0 items in basket
(hint) Double-tap to activate.
Live region (Views): idle
[activation run on "Add item"]
[focused] Add item. Button
[activated] 1 items in basket=5
[moved away] (hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
Error: Enter an email address in the correct format. craig@. Edit box
[back] (hint) Double-tap to activate.
Add item. Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Add item was followed by "1 items in basket" from `AccessibilityNotification.Announcement` at low priority
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: focusing the region read "0 items in basket"; clicking Add item was followed at once by "1 items in basket" with no focus change, for `liveRegion = Polite` plus the `contentDescription` workaround
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Add item button", then "0 items in basket" on the region itself
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after activating Add item, "1 items in basket" at once

---

Sources and index: [Appt accessibility-live-region](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-live-region), [States and properties](../states-and-properties.md)
