# `heading`

A heading. Exact everywhere, without levels.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## What the tests show

The web says "heading level 3 Your basket". Every platform said "heading" and no level. See the heading level entry for the SwiftUI level modifier, which on its own did not make a heading.

## Screen reader output

Verbatim from the saved runs, section 32 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 32. heading
heading level 3 Your basket
end of 32. heading region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
32. heading, Heading.
Your basket, Heading.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
32. heading. Heading
Your basket. Heading
```

## UIKit

**Rating: Exact.** Add the `.header` trait.

API: `.header` trait (state)

## SwiftUI

**Rating: Exact.** Add `.accessibilityAddTraits(.isHeader)`.

API: `.accessibilityHeading(.h1)` or `.accessibilityAddTraits(.isHeader)` (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Your basket, Heading."

## Android Views

**Rating: Exact.** Call `ViewCompat.setAccessibilityHeading(view, true)`.

API: `setAccessibilityHeading(true)` (state)

## Jetpack Compose

**Rating: Exact.** Use `semantics { heading() }`.

API: `semantics { heading() }` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Your basket, heading"

## React Native

**Rating: Exact.** Use `role="heading"` or `accessibilityRole="header"`.

API: `role="heading"` / `accessibilityRole="header"` (state)

## Flutter

**Rating: Exact.** Set `header: true`.

API: `Semantics(header: true)` or `headingLevel:`; iOS `.header`, Android `setHeading()` (state)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "heading level 3 Your basket"

---

Sources and index: [Appt screen-headers](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-headers), [Roles](../roles.md)
