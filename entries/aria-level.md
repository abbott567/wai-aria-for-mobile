# `aria-level` (with `role="heading"`)

Heading levels. Headings everywhere, levels nowhere audible.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | Partial | **Partial** |

## What the tests show

The web says "heading level 2 Delivery". Every platform marks a heading, but no mobile screen reader speaks a level. SwiftUI's level modifier feeds the rotor only; on iOS 26 it did not even make VoiceOver say heading on its own, where the header trait did. Android has no levels at all.

## Screen reader output

Verbatim from the saved runs, section 17 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 17. aria-level
A heading at level 2 made from a div.
heading level 2 Delivery
end of 17. aria-level region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
17. aria-level, Heading.
accessibility Heading(.h2).,. then the plain is Header trait
A11y probe, Heading.
Delivery
Returns, Heading.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
17. aria-level. Heading
Compose: heading(), no level. Views: setAccessibilityHeading
Delivery. Heading
Returns (Views heading). Heading
```

## UIKit

**Rating: Partial.** Add the `.header` trait. There is no level.

API: `.header` trait, no level (state)

## SwiftUI

**Rating: Partial.** Add `.accessibilityAddTraits(.isHeader)`; add `.accessibilityHeading(.h2)` as well if rotor levels matter, but not instead.

API: `.accessibilityHeading(.h1)` sets a level for the rotor but on iOS 26 did not make VoiceOver say heading; add the `.isHeader` trait as well, and no level is spoken (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery" with no heading word at all for `.accessibilityHeading(.h2)` on its own; "Returns, Heading." for `.isHeader`

## Android Views

**Rating: Partial.** Call `ViewCompat.setAccessibilityHeading(view, true)`.

API: `setAccessibilityHeading(true)` (API 28, a compat extra before), no level (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Returns (Views heading), heading"

## Jetpack Compose

**Rating: Partial.** Use `semantics { heading() }` on the text, not `clearAndSetSemantics`, which drops the text.

API: `semantics { heading() }`, no level (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Delivery, heading"

## React Native

**Rating: Partial.** Use `role="heading"` or `accessibilityRole="header"`.

API: `accessibilityRole="header"`, no level (state)

## Flutter

**Rating: Partial.** Set `header: true` or `headingLevel:`; both become a plain heading on mobile.

API: `Semantics(headingLevel:)`; iOS `.header` trait, Android `setHeading()` (API 28+); the level itself reaches only the web (state)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "heading level 2 Delivery"

---

Sources and index: [Appt screen-headers](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-headers), [States and properties](../states-and-properties.md)
