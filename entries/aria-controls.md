# `aria-controls` / `aria-owns` / `aria-flowto`

**On the web:** Says that one element controls another, such as a button and the panel it opens; also owns and flowto for other relationships.

A web screen reader said: "Toggle filters button, the panel appearing silently"

**In short:** Relationships between elements. Nothing native; reading order is the nearest tool.

## What to ask for

### iOS

- **UIKit: Only by a workaround.** Set `accessibilityElements` on the container to control reading order, and move focus to the panel with `.layoutChanged` if the user needs to find it. API: none; `accessibilityElements` sets reading order.
- **SwiftUI: Only by a workaround.** Use `.accessibilitySortPriority()` to put the panel right after its button, or move focus with `AccessibilityFocusState`. API: `.accessibilitySortPriority()`.

What the user hears with VoiceOver: "Toggle filters, Button"

### Android

- **Android Views: Only by a workaround.** Use `accessibilityTraversalAfter` to place the panel after its button. API: `accessibilityTraversalAfter` / `Before`.
- **Jetpack Compose: Only by a workaround.** Use `isTraversalGroup` on the container and `traversalIndex` on the children. API: `semantics { isTraversalGroup = true; traversalIndex }`.

What the user hears with TalkBack: "Toggle filters, button"

### React Native

- **React Native: No.** Nothing; order the elements in the tree so the panel follows its button. API: none.

### Flutter

- **Flutter: Only by a workaround.** Use `sortKey` with an `OrdinalSortKey`; `controlsNodes` reaches only the web. API: `controlsNodes` exists but neither mobile bridge reads it; `sortKey: OrdinalSortKey()` for reading order.

## Why

On the web, activating the button opened the panel silently, and the relationship is only reachable through the rotor. No native platform has a relationship between two elements. What they have is reading order: sort priority on SwiftUI, traversal order on Android. The probe's Compose row read the panel before the button because the walker ignores traversal index; TalkBack's own navigation would honour it.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Weak | Weak | None | Weak | **None** |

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

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Toggle filters, Button"; the panel was hidden so sort priority had nothing to reorder
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Toggle filters button"; the controlled panel was hidden
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after activating Toggle filters, nothing was spoken; the controlled panel appeared silently

---

Sources and index: [Appt accessibility-order](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-order), [States and properties](../states-and-properties.md)
