# `aria-selected`

A selected state. Exact everywhere.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## What the tests show

All three said the same thing in a different order: "Inbox, selected, tab" on the web, "selected, Inbox, Button" on iOS, "selected, Inbox, tab, 1 of 2" on Android. Compose's selectable with the tab role added the position for free.

## Screen reader output

Verbatim from the saved runs, section 7 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 7. aria-selected
Two tabs, the first selected.
Inbox selected tab, 1 of 2
Sent tab, 2 of 2
end of 7. aria-selected region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
7. aria-selected, Heading.
is Selected trait on the first of two
selected, Inbox, Button
Sent, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
7. aria-selected. Heading
Compose: selectable(selected). Views: isSelected
selected. Inbox. Tab. 1 of 2. In list. 2 items
(hint) Double-tap to activate.
Sent. Tab. 2 of 2
(hint) Double-tap to activate.
selected. INBOX (VIEWS). Button. Out of list
```

## UIKit

**Rating: Exact.** Add the `.selected` trait.

API: `.selected` trait (state)

## SwiftUI

**Rating: Exact.** Add `.accessibilityAddTraits(.isSelected)` bound to the state.

API: `.accessibilityAddTraits(.isSelected)` (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 1 Oct 2026: "Selected, inbox, button" and "Sent, button" for `.isSelected` on the first of two buttons; static in the probe

## Android Views

**Rating: Exact.** Set `isSelected` on the view.

API: `isSelected` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Selected, inbox views, button, out of list, double tap to activate" for a `Button` with `isSelected = true`; "out of list" marked leaving the Compose group above it; static in the probe

## Jetpack Compose

**Rating: Exact.** Use `Modifier.selectable(selected = ...)`, with a role, inside `selectableGroup()` for a set.

API: `Modifier.selectable()` or `semantics { selected }` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Selected, inbox, tab 1 of 2" and "Sent, tab 2 of 2, double tap to activate" for `selectable(role = Tab)` inside `selectableGroup()`; static in the probe

## React Native

**Rating: Exact.** Use `aria-selected` or `accessibilityState={{ selected }}`.

API: `aria-selected` / `accessibilityState={{ selected }}` (state)

## Flutter

**Rating: Exact.** Set `selected:` on `Semantics`.

API: `Semantics(selected:)`; iOS `.selected` trait, Android `setSelected()` (state)

## Web reference

- Safari on macOS with VoiceOver, 1 Oct 2026: "Inbox, selected, tab, 1 of 2" and "Sent, tab, 2 of 2"; selection is static in the probe

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
