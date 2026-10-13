# `aria-controls` / `aria-owns` / `aria-flowto`

**On the web:** Says that one element controls another, such as a button and the panel it opens; also owns and flowto for other relationships.

A web screen reader said: "Toggle filters button, the panel appearing silently"

**In short:** Relationships between elements. Nothing native; reading order is the nearest tool.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Order the elements, and move focus if needed.** Set `accessibilityElements` on the container so the panel comes straight after its button in reading order. If the user needs to find the panel after opening it, post `UIAccessibility.post(notification: .layoutChanged, argument: panel)` to move VoiceOver there.

Docs: [accessibilityElements](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityelements), [UIAccessibility.post](https://developer.apple.com/documentation/uikit/uiaccessibility/post(notification:argument:)), [UIAccessibility.Notification.layoutChanged](https://developer.apple.com/documentation/uikit/uiaccessibility/notification/layoutchanged)

#### SwiftUI

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Order the elements, and move focus if needed.** Use `.accessibilitySortPriority()` to put the panel straight after its button, or move focus to it with `@AccessibilityFocusState` when it opens.

Docs: [accessibilitySortPriority](https://developer.apple.com/documentation/swiftui/view/accessibilitysortpriority(_:)), [AccessibilityFocusState](https://developer.apple.com/documentation/swiftui/accessibilityfocusstate)

What the user hears with VoiceOver: "Toggle filters, Button"

### Android

#### Android Views

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Order the elements.** Set `accessibilityTraversalAfter` on the panel to the button's id so TalkBack reads it next.

Docs: [View.setAccessibilityTraversalAfter](https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int))

#### Jetpack Compose

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Order the elements.** Add `Modifier.semantics { isTraversalGroup = true }` on the container and `traversalIndex` on the children so the panel follows its button.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Toggle filters, button"

### React Native

#### React Native

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Order the elements.** Place the panel straight after its button in the component tree; there is no relationship prop that reaches either platform.

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Order the elements.** Use `sortKey: OrdinalSortKey(n)` so the panel follows its button; `controlsNodes` reaches only the web.

Docs: [SemanticsProperties.sortKey](https://api.flutter.dev/flutter/semantics/SemanticsProperties/sortKey.html), [OrdinalSortKey](https://api.flutter.dev/flutter/semantics/OrdinalSortKey-class.html), [SemanticsProperties.controlsNodes](https://api.flutter.dev/flutter/semantics/SemanticsProperties/controlsNodes.html)

## Why

On the web, activating the button opened the panel silently, and the relationship is only reachable through the rotor. No native platform has a relationship between two elements. What they have is reading order: sort priority on SwiftUI, traversal order on Android. The probe's Compose row read the panel before the button because the walker ignores traversal index; TalkBack's own navigation would honour it.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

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
Toggle filters, Button
[activation run on "Toggle filters"]
[focused] Toggle filters, Button
[activated] Filter panel content
[moved away and back] Toggle filters, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
21. aria-controls / aria-owns / aria-flowto. Heading
Plums. 3 of 3
(hint) Double-tap to activate.
Toggle filters. Button
(hint) Double-tap to activate.
TOGGLE FILTERS (VIEWS). Button
[activation run on "Toggle filters"]
[focused] Toggle filters. Button
[moved away] 18. aria-posinset / aria-setsize. Heading
[back] (hint) Double-tap to activate.
Toggle filters. Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Toggle filters, Button"; the panel was hidden so sort priority had nothing to reorder
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: activating Toggle filters was followed by "Filter panel content", VoiceOver's cursor moved to the panel by `AccessibilityFocusState`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "Toggle filters (Views), button"; the panel, placed after the button with `accessibilityTraversalAfter`, appeared silently on activation
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Toggle filters button"; the controlled panel was hidden
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after activating Toggle filters, nothing was spoken; the controlled panel appeared silently
- **Web:** Safari on macOS with VoiceOver, 13 Oct 2026, activation over AppleScript, rebuilt page: after activating Toggle filters, nothing; the controlled panel appeared silently

---

Sources and index: [Appt accessibility-order](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-order), [States and properties](../states-and-properties.md)
