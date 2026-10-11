# `separator`

A separator. Web only, and that is fine.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| None | None | None | None | None | None | **None** |

## What the tests show

The web says "horizontal separator". Every native divider was silent, which matches the usual intent of a visual rule.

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

## UIKit

**Rating: None.** Nothing; keep dividers out of the accessibility tree.

API: none; VoiceOver skips `UIView` dividers with no label (none)

## SwiftUI

**Rating: None.** Nothing; `Divider` is already hidden.

API: `Divider` is hidden from VoiceOver (none)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Before the rule" then "After the rule"; the `Divider` was silent

## Android Views

**Rating: None.** Nothing; mark decorative dividers not important for accessibility.

API: none; dividers are `importantForAccessibility = no` (none)

## Jetpack Compose

**Rating: None.** Nothing; `HorizontalDivider` has no semantics.

API: `HorizontalDivider` has no semantics (none)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Before the rule" then "After the rule"; the `HorizontalDivider` was silent

## React Native

**Rating: None.** Nothing; `role="separator"` is accepted and silent.

API: `role="separator"` accepted, no `accessibilityRole` value (none)

## Flutter

**Rating: None.** Nothing.

API: none (none)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Before the rule", "horizontal separator", "After the rule"

---

Sources and index: [Roles](../roles.md)
