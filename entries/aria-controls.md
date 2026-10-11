# `aria-controls` / `aria-owns` / `aria-flowto`

Relationships between elements. Nothing native; reading order is the nearest tool.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Weak | Weak | None | Weak | **None** |

## What the tests show

On the web, activating the button opened the panel silently, and the relationship is only reachable through the rotor. No native platform has a relationship between two elements. What they have is reading order: sort priority on SwiftUI, traversal order on Android. The probe's Compose row read the panel before the button because the walker ignores traversal index; TalkBack's own navigation would honour it.

## Screen reader output

Verbatim from the saved runs, section 21 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 21. aria-controls, aria-owns, aria-flowto
A button that controls a panel elsewhere on the page.
Toggle filters button
end of 21. aria-controls, aria-owns, aria-flowto region
heading level 2 Roles
[activation run on "Toggle filters"]
[focused] Toggle filters button
[activated]
[moved away and back] Toggle filters button
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
21. aria-controls slash aria-owns slash aria-flowto, Heading
No relationship; accessibility Sort Priority orders reading
Toggle filters, Button
[activation run on "Toggle filters"]
[focused] Toggle filters, Button
[activated] Vertical scroll bar, 29 pages, 47%, adjustable, Swipe up or down with one finger to adjust the value.
[moved away and back] Toggle filters, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
21. aria-controls / aria-owns / aria-flowto. Heading
Compose: isTraversalGroup + traversalIndex. Views: accessibilityTraversalAfter
Filter panel content (read second)
(hint) Double-tap to activate.
Toggle filters (read first). Button
```

## UIKit

**Rating: Weak.** Set `accessibilityElements` on the container to control reading order, and move focus to the panel with `.layoutChanged` if the user needs to find it.

API: none; `accessibilityElements` sets reading order (workaround)

## SwiftUI

**Rating: Weak.** Use `.accessibilitySortPriority()` to put the panel right after its button, or move focus with `AccessibilityFocusState`.

API: `.accessibilitySortPriority()` (workaround)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Toggle filters, Button"; the panel was hidden so sort priority had nothing to reorder

## Android Views

**Rating: Weak.** Use `accessibilityTraversalAfter` to place the panel after its button.

API: `accessibilityTraversalAfter` / `Before` (workaround)

## Jetpack Compose

**Rating: Weak.** Use `isTraversalGroup` on the container and `traversalIndex` on the children.

API: `semantics { isTraversalGroup = true; traversalIndex }` (workaround)

## React Native

**Rating: None.** Nothing; order the elements in the tree so the panel follows its button.

API: none (none)

## Flutter

**Rating: Weak.** Use `sortKey` with an `OrdinalSortKey`; `controlsNodes` reaches only the web.

API: `controlsNodes` exists but neither mobile bridge reads it; `sortKey: OrdinalSortKey()` for reading order (workaround)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Toggle filters button"; the controlled panel was hidden
- Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after activating Toggle filters, nothing was spoken; the controlled panel appeared silently

---

Sources and index: [Appt accessibility-order](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-order), [States and properties](../states-and-properties.md)
