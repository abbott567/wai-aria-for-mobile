# `aria-selected`

**On the web:** Marks the selected item in a set such as tabs or options.

A web screen reader said: "Inbox selected tab 1 of 2"

**In short:** A selected state. Exact everywhere.

## What to ask for

### iOS

- **UIKit: Yes, and it sounds the same.** Add the `.selected` trait. API: `.selected` trait.
- **SwiftUI: Yes, and it sounds the same.** Add `.accessibilityAddTraits(.isSelected)` bound to the state. API: `.accessibilityAddTraits(.isSelected)`.

What the user hears with VoiceOver: "selected, Inbox, Button"

### Android

- **Android Views: Yes, and it sounds the same.** Set `isSelected` on the view. API: `isSelected`.
- **Jetpack Compose: Yes, and it sounds the same.** Use `Modifier.selectable(selected = ...)`, with a role, inside `selectableGroup()` for a set. API: `Modifier.selectable()` or `semantics { selected }`.

What the user hears with TalkBack: "selected, Inbox, tab, 1 of 2"

### React Native

- **React Native: Yes, and it sounds the same.** Use `aria-selected` or `accessibilityState={{ selected }}`. API: `aria-selected` / `accessibilityState={{ selected }}`.

### Flutter

- **Flutter: Yes, and it sounds the same.** Set `selected:` on `Semantics`. API: `Semantics(selected:)`; iOS `.selected` trait, Android `setSelected()`.

## Why

All three said the same thing in a different order: "Inbox, selected, tab" on the web, "selected, Inbox, Button" on iOS, "selected, Inbox, tab, 1 of 2" on Android. Compose's selectable with the tab role added the position for free.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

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

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 1 Oct 2026: "Selected, inbox, button" and "Sent, button" for `.isSelected` on the first of two buttons; static in the probe
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Selected, inbox views, button, out of list, double tap to activate" for a `Button` with `isSelected = true`; "out of list" marked leaving the Compose group above it; static in the probe
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Selected, inbox, tab 1 of 2" and "Sent, tab 2 of 2, double tap to activate" for `selectable(role = Tab)` inside `selectableGroup()`; static in the probe
- **Web:** Safari on macOS with VoiceOver, 1 Oct 2026: "Inbox, selected, tab, 1 of 2" and "Sent, tab, 2 of 2"; selection is static in the probe

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
