# `aria-label`

A name that replaces the content. Exact everywhere, with one Compose trap.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## What the tests show

Every platform has a property that names an element, and every screen reader spoke the name and role and nothing else: "Search, Button" on iOS, "Search button" on the web, and the same on Android once the right Compose call was used. The trap is Compose: a content description set through the ordinary semantics modifier is added to the children's text rather than replacing it, so the Pixel read "Search, magnifying glass, button" for an icon button whose icon was an emoji. The clearing form of the modifier gave "Search, button".

## Screen reader output

Verbatim from the saved runs, section 1 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 1. aria-label
A button whose only content is an icon, named by aria-label.
Search button
end of 1. aria-label region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
1. aria-label, Heading
Icon button named with accessibility Label
Search, Button
```

## UIKit

**Rating: Exact.** Set `accessibilityLabel`. It replaces whatever the element would otherwise be called.

API: `accessibilityLabel` (state)

## SwiftUI

**Rating: Exact.** Use `.accessibilityLabel()`. It replaces the derived name, as on the web.

API: `.accessibilityLabel()` (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Search, button"

## Android Views

**Rating: Exact.** Set `contentDescription`. On a text view it replaces the text, which is the web behaviour.

API: `contentDescription` (state)

## Jetpack Compose

**Rating: Exact.** Use `clearAndSetSemantics { contentDescription = ... }` when the name must replace the content, or `Image`/`Icon` with a `contentDescription` and no text child. Plain `semantics { contentDescription }` on a node with text children is spoken in addition to that text.

API: `clearAndSetSemantics { contentDescription }` to replace the name; plain `semantics { contentDescription }` on a merged node is spoken in addition to the children's text (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Search, magnifying glass, button" with `semantics { contentDescription }` on an icon button whose child text was the emoji; "Search, button" with `clearAndSetSemantics`

## React Native

**Rating: Exact.** Use `aria-label` or `accessibilityLabel`; both reach the native label on each platform.

API: `aria-label` / `accessibilityLabel` (state)

## Flutter

**Rating: Exact.** Pass `label:` to `Semantics`; it becomes the iOS label and the Android content description.

API: `Semantics(label:)`; iOS `accessibilityLabel`, Android `contentDescription` (state)

## Web reference

- Safari on macOS with VoiceOver, 25 Sep 2026: "Search, button"

---

Sources and index: [Appt accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label), [States and properties](../states-and-properties.md)
