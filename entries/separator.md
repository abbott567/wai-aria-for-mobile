# `separator`

**On the web:** A divider between sections.

A web screen reader said: "horizontal separator"

**In short:** A separator. Web only, and that is fine.

## What to ask for

### iOS

- **UIKit: No.** Nothing; keep dividers out of the accessibility tree. API: none; VoiceOver skips `UIView` dividers with no label.
- **SwiftUI: No.** Nothing; `Divider` is already hidden. API: `Divider` is hidden from VoiceOver.

What the user hears with VoiceOver: "nothing"

### Android

- **Android Views: No.** Nothing; mark decorative dividers not important for accessibility. API: none; dividers are `importantForAccessibility = no`.
- **Jetpack Compose: No.** Nothing; `HorizontalDivider` has no semantics. API: `HorizontalDivider` has no semantics.

What the user hears with TalkBack: "nothing"

### React Native

- **React Native: No.** Nothing; `role="separator"` is accepted and silent. API: `role="separator"` accepted, no `accessibilityRole` value.

### Flutter

- **Flutter: No.** Nothing. API: none.

## Why

The web says "horizontal separator". Every native divider was silent, which matches the usual intent of a visual rule.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| None | None | None | None | None | None | **None** |

## Screen reader output

Verbatim from the saved runs, section 43 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 43. separator
Before the rule
horizontal separator
After the rule
end of 43. separator region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
43. separator, Heading
Before the rule
After the rule
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
43. separator. Heading
Before the rule
After the rule
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Before the rule" then "After the rule"; the `Divider` was silent
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Before the rule" then "After the rule"; the `HorizontalDivider` was silent
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Before the rule", "horizontal separator", "After the rule"

---

Sources and index: [Roles](../roles.md)
