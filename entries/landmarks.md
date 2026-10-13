# `banner` / `navigation` / `main` / `contentinfo`

**On the web:** Page regions a screen reader can jump between: banner, navigation, main, content info.

A web screen reader said: "content information, on reaching the footer"

**In short:** Landmarks. Web only.

## What to ask for

### iOS

- **UIKit: No.** Nothing; use headings to give the same navigation. API: none; `UINavigationBar` and `UIToolbar` are announced by name, no landmark navigation.
- **SwiftUI: No.** Nothing; use headings. API: none.

What the user hears with VoiceOver: "nothing"

### Android

- **Android Views: Only by a workaround.** A pane title on a major region is the nearest thing; otherwise headings. API: none; `setPaneTitle()` is the nearest thing.
- **Jetpack Compose: Only by a workaround.** `paneTitle` on a major region; otherwise headings. API: none; `paneTitle`.

What the user hears with TalkBack: "nothing"

### React Native

- **React Native: No.** The landmark roles are accepted and do nothing on iOS; use headings. API: `role="banner"`, `"navigation"`, `"main"`, `"contentinfo"` all accepted, no iOS trait; `accessibilityRole="toolbar"` is spoken as value text on iOS.

### Flutter

- **Flutter: No.** The landmark roles reach only the web; use headings. API: `SemanticsRole.main` / `.navigation` / `.complementary` / `.contentInfo` exist; neither mobile bridge reads them.

## Why

The web page's landmarks are reachable through the rotor and announced on entry and exit. No mobile screen reader has landmarks, and every native line is either nothing or a pane title. Headings are the mobile substitute.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| None | None | Weak | Weak | None | None | **None** |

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

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "end of main", "content information" at the foot of the page; the landmarks are reachable by the rotor

---

Sources and index: [Appt screen-skip](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-skip), [Roles](../roles.md)
