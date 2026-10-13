# `presentation` / `none`

**On the web:** Removes an element's role while keeping its content.

A web screen reader said: "Text after a presentational image, the image skipped"

**In short:** Removing a role. Hide the element instead.

## What to ask for

### iOS

- **UIKit: Yes, and it sounds the same.** Set `isAccessibilityElement = false`; children that matter need their own elements. API: `isAccessibilityElement = false`.
- **SwiftUI: Yes, and it sounds the same.** Use `.accessibilityHidden(true)`, or `.accessibilityElement(children: .ignore)` to drop a container's own semantics. API: `.accessibilityHidden(true)` or `.accessibilityElement(children: .ignore)`.

What the user hears with VoiceOver: "Text after a presentational image"

### Android

- **Android Views: Yes, and it sounds the same.** Set `importantForAccessibility = no`. API: `importantForAccessibility = no`.
- **Jetpack Compose: Yes, and it sounds the same.** Use `clearAndSetSemantics {}` on a container to drop its own semantics while keeping the children. API: `clearAndSetSemantics {}` on a container to drop its own semantics.

What the user hears with TalkBack: "Text after a presentational image"

### React Native

- **React Native: Yes, and it sounds the same.** Use `role="none"` or `accessible={false}`. API: `role="none"` / `accessibilityRole="none"`; `accessible={false}`.

### Flutter

- **Flutter: Yes, and it sounds the same.** Use `ExcludeSemantics`, or `BlockSemantics` for an overlay. API: `ExcludeSemantics`; `BlockSemantics` for overlays.

## Why

The web read the presentational list as plain text. Native has no role-only removal: hiding the element is the tool, and the probe's hidden image was skipped on every platform. The difference from the web is that hidden content is gone entirely, so children must stay reachable another way.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## Screen reader output

Verbatim from the saved runs, section 44 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 44. presentation and none
Not announced as a list
 Text after a presentational image
end of 44. presentation and none region
end of main
content information
End of reference page.
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
44. presentation slash none, Heading
accessibility Hidden, and children: .ignore
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
44. presentation / none. Heading
clearAndSetSemantics {} drops a node's own semantics
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Text after a presentational image"; the hidden image was silent
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Text after a presentational image"; the glyph under `clearAndSetSemantics {}` was silent
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Not announced as a list", "Text after a presentational image"

---

Sources and index: [Appt accessibility-focusable](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-focusable), [Roles](../roles.md)
