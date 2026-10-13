# `aria-selected`

**On the web:** Marks the selected item in a set such as tabs or options.

A web screen reader said: "Inbox selected tab 1 of 2"

**In short:** A selected state. Exact everywhere.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Add the selected trait.** Add the `.selected` trait to the selected item and remove it from the others. VoiceOver reads "selected, Inbox, button".

Docs: [UIAccessibilityTraits.selected](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/selected)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Add the selected trait.** Add `.accessibilityAddTraits(.isSelected)` to the selected item, bound to the state. VoiceOver reads "selected, Inbox, button".

Docs: [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isSelected](https://developer.apple.com/documentation/swiftui/accessibilitytraits/isselected)

What the user hears with VoiceOver: "selected, Inbox, Button"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set isSelected.** Set `isSelected = true` on the selected view. TalkBack reads "selected, Inbox".

Docs: [View.setSelected](https://developer.android.com/reference/android/view/View#setSelected(boolean))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use selectable.** Use `Modifier.selectable(selected = isSelected, role = Role.Tab, onClick = ...)` on each item, inside a container with `Modifier.selectableGroup()`. TalkBack reads "selected, Inbox, tab, 1 of 2".

Docs: [selectable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/selection/package-summary), [selected](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Tab](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

What the user hears with TalkBack: "selected, Inbox, tab, 1 of 2"

### React Native

#### React Native

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set the selected state.** Add `aria-selected` (or `accessibilityState={{ selected }}`) to the selected item.

Docs: [aria-selected](https://reactnative.dev/docs/accessibility#aria-selected), [accessibilityState](https://reactnative.dev/docs/accessibility#accessibilitystate)

### Flutter

#### Flutter

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set selected.** Pass `selected: true` to the item's `Semantics`.

Docs: [SemanticsProperties.selected](https://api.flutter.dev/flutter/semantics/SemanticsProperties/selected.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## Why

All three said the same thing in a different order: "Inbox, selected, tab" on the web, "selected, Inbox, Button" on iOS, "selected, Inbox, tab, 1 of 2" on Android. Compose's selectable with the tab role added the position for free.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## Screen reader output

Verbatim from the saved runs, section 7 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 7. aria-selected
Two tabs, the first selected.
Inbox selected tab, 1 of 2
Sent tab, 2 of 2
end of 7. aria-selected region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
7. aria-selected, Heading.
selected, Inbox, Button
Sent, Button
Folders (UlKit), selected, Inbox, Button
Sent, Button
[activation run on "Sent"]
[focused] Sent, Button
[activated] Sent, Button
[moved away and back] selected, Sent, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
7. aria-selected. Heading
selected. Inbox. Tab. 1 of 2. In list. 2 items
(hint) Double-tap to activate.
Sent. Tab. 2 of 2
(hint) Double-tap to activate.
selected. INBOX (VIEWS). Button. Out of list
[activation run on "Inbox (Views)"]
[focused] selected. INBOX (VIEWS). Button
[moved away] 3. aria-describedby. Heading
[back] (hint) Double-tap to activate.
INBOX (VIEWS). Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Folders (UIKit), selected, Inbox, Button" then "Sent, Button" for buttons in a semantic group; activating Sent and returning read "selected, Sent, Button"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 1 Oct 2026: "Selected, inbox, button" and "Sent, button" for `.isSelected` on the first of two buttons; static in the probe
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Selected, inbox views, button, out of list, double tap to activate" for a `Button` with `isSelected = true`; "out of list" marked leaving the Compose group above it; static in the probe
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Selected, inbox, tab 1 of 2" and "Sent, tab 2 of 2, double tap to activate" for `selectable(role = Tab)` inside `selectableGroup()`; static in the probe
- **Web:** Safari on macOS with VoiceOver, 1 Oct 2026: "Inbox, selected, tab, 1 of 2" and "Sent, tab, 2 of 2"; selection is static in the probe

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
