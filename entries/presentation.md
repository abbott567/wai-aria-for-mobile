# `presentation` / `none`

Removing a role. Hide the element instead.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## What the tests show

The web read the presentational list as plain text. Native has no role-only removal: hiding the element is the tool, and the probe's hidden image was skipped on every platform. The difference from the web is that hidden content is gone entirely, so children must stay reachable another way.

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

## UIKit

**Rating: Exact.** Set `isAccessibilityElement = false`; children that matter need their own elements.

API: `isAccessibilityElement = false` (state)

## SwiftUI

**Rating: Exact.** Use `.accessibilityHidden(true)`, or `.accessibilityElement(children: .ignore)` to drop a container's own semantics.

API: `.accessibilityHidden(true)` or `.accessibilityElement(children: .ignore)` (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Text after a presentational image"; the hidden image was silent

## Android Views

**Rating: Exact.** Set `importantForAccessibility = no`.

API: `importantForAccessibility = no` (state)

## Jetpack Compose

**Rating: Exact.** Use `clearAndSetSemantics {}` on a container to drop its own semantics while keeping the children.

API: `clearAndSetSemantics {}` on a container to drop its own semantics (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Text after a presentational image"; the glyph under `clearAndSetSemantics {}` was silent

## React Native

**Rating: Exact.** Use `role="none"` or `accessible={false}`.

API: `role="none"` / `accessibilityRole="none"`; `accessible={false}` (state)

## Flutter

**Rating: Exact.** Use `ExcludeSemantics`, or `BlockSemantics` for an overlay.

API: `ExcludeSemantics`; `BlockSemantics` for overlays (state)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Not announced as a list", "Text after a presentational image"

---

Sources and index: [Appt accessibility-focusable](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-focusable), [Roles](../roles.md)
