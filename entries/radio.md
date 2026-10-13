# `radio` / `radiogroup`

**On the web:** One choice from a set, inside a named group.

A web screen reader said: "Standard selected radio button, 1 of 2, in the Delivery speed group"

**In short:** Radio buttons and their group. Exact on Android; buttons with selection on iOS.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Buttons with selection in a named group.** Make each option a button, add the `.selected` trait to the chosen one, and put them in a container with `accessibilityContainerType = .semanticGroup` and an `accessibilityLabel` of the group name. VoiceOver reads the group name once on entry, then "selected, Standard, button". There is no radio role.

Docs: [UIAccessibilityTraits.selected](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/selected), [accessibilityContainerType](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitycontainertype), [accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

#### SwiftUI

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Buttons with selection in a contained group.** Use buttons with `.accessibilityAddTraits(.isSelected)` on the chosen one, inside a container with `.accessibilityElement(children: .contain)` and `.accessibilityLabel("Delivery speed")`. VoiceOver reads "Delivery speed, selected, Standard, button".

Docs: [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isSelected](https://developer.apple.com/documentation/swiftui/accessibilitytraits/isselected), [accessibilityElement](https://developer.apple.com/documentation/swiftui/view/accessibilityelement(children:)), [accessibilityLabel](https://developer.apple.com/documentation/swiftui/view/accessibilitylabel(_:))

What the user hears with VoiceOver: "Delivery speed, selected, Standard, Button"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use RadioGroup and RadioButton.** Use a `RadioGroup` of `RadioButton`s. TalkBack reads "selected, Standard, radio button" and "not selected" on the others.

Docs: [RadioGroup](https://developer.android.com/reference/android/widget/RadioGroup), [RadioButton](https://developer.android.com/reference/android/widget/RadioButton)

**Custom view.** Set the node's class name to `android.widget.RadioButton` with `isCheckable` and `isChecked`.

Docs: [RadioButton](https://developer.android.com/reference/android/widget/RadioButton), [AccessibilityNodeInfoCompat.setCheckable](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setCheckable(boolean)), [AccessibilityNodeInfoCompat.setChecked](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setChecked(boolean))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Selectable with the radio role in a group.** Use `Modifier.selectable(selected = ..., role = Role.RadioButton, onClick = ...)` on each option inside a container with `Modifier.selectableGroup()`. TalkBack reads "selected, Standard, radio button, 1 of 2".

Docs: [selectable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/selection/package-summary), [selected](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)

What the user hears with TalkBack: "Selected, Standard, radio button, 1 of 2"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Radio and radiogroup roles.** Set `role="radio"` with `accessibilityState={{ checked }}` on each option and `role="radiogroup"` on the container. iOS speaks the roles as value text.

Docs: [role](https://reactnative.dev/docs/accessibility#role), [accessibilityState](https://reactnative.dev/docs/accessibility#accessibilitystate)

### Flutter

#### Flutter

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Checked in a mutually exclusive group.** Pass `checked:` and `inMutuallyExclusiveGroup: true` to each option and `SemanticsRole.radioGroup` to the container. Android gets radio buttons; iOS buttons with selection.

Docs: [SemanticsProperties.checked](https://api.flutter.dev/flutter/semantics/SemanticsProperties/checked.html), [SemanticsProperties.inMutuallyExclusiveGroup](https://api.flutter.dev/flutter/semantics/SemanticsProperties/inMutuallyExclusiveGroup.html), [SemanticsRole](https://api.flutter.dev/flutter/dart-ui/SemanticsRole.html)

## Why

The web says "Standard selected radio button, 1 of 2" inside a named group. Android matched it in both Views and Compose, with the group giving "1 of 2". iOS has no radio role or group: the probe's buttons read "Delivery speed, selected, Standard, Button", the container's label spoken once on entry, which is the best iOS can do.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Exact | Exact | Partial | Partial | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 25 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 25. radio and radiogroup
Delivery speed group
Delivery speed
Standard selected radio button, 1 of 2
 Standard
Express radio button, 2 of 2
 Express
end of Delivery speed group
end of 25. radio and radiogroup region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
radiogroup, Heading 25. radio slash
Delivery speed, selected, Standard, Button
Express, Button
Delivery speed (UlKit), selected, Standard, Button
Button Express,
[activation run on "Express"]
[focused] Delivery speed, Express, Button
[activated] Delivery speed, Express, Button
[moved away and back] Button selected, Express,
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
25. radio / radiogroup. Heading
Selected. Standard. Radio button. 1 of 2. In list. 2 items
(hint) Double-tap to toggle.
Not selected. Express. Radio button. 2 of 2
23. link. Heading. Out of list
(hint) Double-tap to toggle.
selected. Standard (Views). Radio button
(hint) Double-tap to toggle.
not selected. Express (Views). Radio button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Delivery speed (UIKit), selected, Standard, Button" then "Express, Button" for a semantic group with a label
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery speed, selected, Standard, Button" on entering the `.contain` group, then "Express, Button"; the group name is spoken once on entry
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "selected, Standard (Views), radio button" and "not selected, Express (Views), radio button" for a `RadioGroup`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "selected, Standard (Views), radio button" and "not selected, Express (Views), radio button"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Selected, Standard, radio button, 1 of 2, in list, 2 items" and "Not selected, Express, radio button, 2 of 2" for `selectable(role = RadioButton)` in a `selectableGroup()`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Delivery speed group", "Standard selected radio button, 1 of 2", "Express radio button, 2 of 2", "end of Delivery speed group"

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [Roles](../roles.md)
