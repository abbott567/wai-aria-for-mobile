# `banner` / `navigation` / `main` / `contentinfo`

Landmarks. Web only.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| None | None | Weak | Weak | None | None | **None** |

## What the tests show

The web page's landmarks are reachable through the rotor and announced on entry and exit. No mobile screen reader has landmarks, and every native line is either nothing or a pane title. Headings are the mobile substitute.

## Screen reader output

Verbatim from the saved runs, section 42 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 42. banner, navigation, main, contentinfo
Landmarks. This page has a header, nav, main and footer around it; use the rotor or landmark navigation.
end of 42. banner, navigation, main, contentinfo region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
navigation slash main slash contentinfo, Heading 42. banner slash
No landmarks on iOS; nothing to hear here
Landmarks have no equivalent.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
42. banner / navigation / main / contentinfo. Heading
No landmarks; paneTitle is the nearest thing
Landmarks have no equivalent.
```

## UIKit

**Rating: None.** Nothing; use headings to give the same navigation.

API: none; `UINavigationBar` and `UIToolbar` are announced by name, no landmark navigation (none)

## SwiftUI

**Rating: None.** Nothing; use headings.

API: none (none)

## Android Views

**Rating: Weak.** A pane title on a major region is the nearest thing; otherwise headings.

API: none; `setPaneTitle()` is the nearest thing (workaround)

## Jetpack Compose

**Rating: Weak.** `paneTitle` on a major region; otherwise headings.

API: none; `paneTitle` (workaround)

## React Native

**Rating: None.** The landmark roles are accepted and do nothing on iOS; use headings.

API: `role="banner"`, `"navigation"`, `"main"`, `"contentinfo"` all accepted, no iOS trait; `accessibilityRole="toolbar"` is spoken as value text on iOS (state / none)

## Flutter

**Rating: None.** The landmark roles reach only the web; use headings.

API: `SemanticsRole.main` / `.navigation` / `.complementary` / `.contentInfo` exist; neither mobile bridge reads them (none)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "end of main", "content information" at the foot of the page; the landmarks are reachable by the rotor

---

Sources and index: [Appt screen-skip](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-skip), [Roles](../roles.md)
