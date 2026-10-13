# `banner` / `navigation` / `main` / `contentinfo`

**On the web:** Page regions a screen reader can jump between: banner, navigation, main, content info.

A web screen reader said: "content information, on reaching the footer"

**In short:** Landmarks. Web only.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Use headings instead.** There are no landmarks on iOS. Give each major region a heading with the `.header` trait so users can jump between them.

Docs: [UIAccessibilityTraits.header](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/header)

#### SwiftUI

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Use headings instead.** Give each major region a heading with `.accessibilityAddTraits(.isHeader)`.

Docs: [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isHeader](https://developer.apple.com/documentation/swiftui/accessibilitytraits/isheader)

What the user hears with VoiceOver: "nothing"

### Android

#### Android Views

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use headings, and a pane title for a major region.** Give each major region a heading with `setAccessibilityHeading`; `setAccessibilityPaneTitle` on a region is announced once when it appears.

Docs: [View.setAccessibilityHeading](https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)), [View.setAccessibilityPaneTitle](https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence))

#### Jetpack Compose

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use headings, and a pane title for a major region.** Give each major region a `heading()`; `paneTitle` is announced once when the region appears.

Docs: [heading](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "nothing"

### React Native

#### React Native

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Use headings instead.** The landmark roles are accepted and do nothing on iOS; use `role="heading"` on each region's title.

Docs: [role](https://reactnative.dev/docs/accessibility#role)

### Flutter

#### Flutter

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Use headings instead.** The landmark roles reach only the web; give each region `header: true`.

Docs: [SemanticsProperties.header](https://api.flutter.dev/flutter/semantics/SemanticsProperties/header.html)

## Why

The web page's landmarks are reachable through the rotor and announced on entry and exit. No mobile screen reader has landmarks, and every native line is either nothing or a pane title. Headings are the mobile substitute.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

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
