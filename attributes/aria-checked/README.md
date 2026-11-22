# `aria-checked`

**On the web:** The checked, unchecked or mixed state of a checkbox-like control, announced on focus and on change.

A web screen reader said: "Agree to terms ticked tickbox, then unticked"

**In short:** A checked state. Real on Android Views and the web; a switch on iOS; silent when unchecked in Compose.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [Similar](#uikit) | [Similar](#swiftui) | [Exact](#android-views) | [Exact](#jetpack-compose) | [Similar](#react-native) | [Similar](#flutter) |

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-checked), which gives four values. The descriptions are the specification's own words.

| Value | What it means |
| --- | --- |
| `true` | "The element is checked." |
| `false` | "The element supports being checked but is not currently checked." |
| `mixed` | "Indicates a mixed mode value for a tri-state checkbox or menuitemcheckbox." |
| `undefined` (the default) | "The element does not support being checked." |

The specification says `mixed` is not supported on radio buttons, menu item radios or switches, where it is to be treated as `false`.

**Still to do:** agree the examples every app must show so that each of these values is covered, and check the apps against that list.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Similar.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Toggle button trait with a value.** On iOS 17 and later, add the `.toggleButton` trait and set `accessibilityValue` to "checked", "unchecked" or "mixed", updating it on change. VoiceOver reads "Agree to terms, switch button, checked" and announces the new value on toggle. It will say "switch button", never "checkbox".

Docs: [UIAccessibilityTraits.toggleButton](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/togglebutton), [accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue)

**Before iOS 17.** On iOS 16 and earlier there is no toggle trait. Give the control the `.button` trait and set `accessibilityValue` to "checked", "unchecked" or "mixed", updating it on change. VoiceOver reads "Agree to terms, checked, button" and announces the new value on toggle; the user is not told it is a toggle, but the state is read.

Docs: [UIAccessibilityTraits.button](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/button), [accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue)

#### SwiftUI

**Similar.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Toggle trait with a value.** Add `.accessibilityAddTraits(.isToggle)` and `.accessibilityValue(isChecked ? "checked" : "unchecked")` to the control, with "mixed" for the third state. VoiceOver reads "Agree to terms, switch button, checked".

Docs: [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isToggle](https://developer.apple.com/documentation/swiftui/accessibilitytraits/istoggle), [accessibilityValue](https://developer.apple.com/documentation/swiftui/view/accessibilityvalue(_:))

**Use Toggle.** If a system control fits, `Toggle` does this itself, read as "switch button, on".

Docs: [Toggle](https://developer.apple.com/documentation/swiftui/toggle)

What the user hears with VoiceOver: "Agree to terms, Switch button, checked, then Unchecked"

### Android

#### Android Views

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use the CheckBox widget.** Use a `CheckBox` (or `MaterialCheckBox`). TalkBack reads "ticked, Agree to terms, tick box" and announces "not ticked" at the moment it is toggled.

Docs: [CheckBox](https://developer.android.com/reference/android/widget/CheckBox), [MaterialCheckBox](https://developer.android.com/reference/com/google/android/material/checkbox/MaterialCheckBox)

**Custom view.** For a custom view, set the node's class name to `android.widget.CheckBox` with `isCheckable = true` and `isChecked` through an accessibility delegate, and also call `ViewCompat.setStateDescription(view, "not ticked")` when unchecked. With all three, TalkBack reads it exactly as it reads the widget: "ticked, Agree to terms, tick box", "not ticked" at the moment it is toggled, and "not ticked" on return. Without the state description it said nothing for the unchecked state and nothing on toggle, even with the class name. The `CheckBox` widget needs none of this.

Docs: [CheckBox](https://developer.android.com/reference/android/widget/CheckBox), [AccessibilityNodeInfoCompat.setCheckable](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setCheckable(boolean)), [AccessibilityNodeInfoCompat.setChecked](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setChecked(boolean)), [ViewCompat.setStateDescription](https://developer.android.com/reference/androidx/core/view/ViewCompat#setStateDescription(android.view.View,java.lang.CharSequence))

#### Jetpack Compose

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Checkbox role with a state description.** Use `Modifier.toggleable(value = checked, role = Role.Checkbox, onValueChange = ...)` on the row and set `stateDescription = if (checked) "ticked" else "not ticked"` in the same semantics. With the state description TalkBack reads "ticked, Agree to terms, tick box", announces "not ticked" at the moment it is toggled, and reads "not ticked" on return, the same as the web. Without it TalkBack 17 says nothing for the unchecked state and only beeps on toggle.

Docs: [toggleable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/selection/package-summary), [role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)

**Embed a Views CheckBox.** Where the state matters most, an `AndroidView` wrapping a `CheckBox` gives the native behaviour, including the change announcement.

Docs: [AndroidView](https://developer.android.com/reference/kotlin/androidx/compose/ui/viewinterop/package-summary)

What the user hears with TalkBack: "ticked, Agree to terms, tick box; not ticked announced on toggle (Compose with a state description, or a Views CheckBox)"

### React Native

**Similar.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Set the checked state.** Add `aria-checked={value}` (or `accessibilityState={{ checked }}`), with `"mixed"` accepted. Android gets a checkable node; iOS reads "checked", "unchecked" or "mixed" as value text after the role. With `"mixed"`, also give the control an `aria-label`: on Android React Native 0.88 builds the description from that label and the word "mixed", so without one TalkBack reads "mixed, tick box" and no name. On Android TalkBack says nothing at the moment the box is ticked or unticked; the new state is read only when focus comes back to it. If the change must be heard at once, announce it.

Docs: [aria-checked](https://reactnative.dev/docs/accessibility#aria-checked), [accessibilityState](https://reactnative.dev/docs/accessibility#accessibilitystate), [aria-label](https://reactnative.dev/docs/accessibility#aria-label)

### Flutter

**Similar.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum. The half-ticked state is the exception. On iOS it is read as "off", so a half-ticked checkbox tells the user it is not ticked at all. If the half-ticked state matters, put it in the label as well, such as "Select all, partly selected".

**Set checked and enabled.** Pass `checked:` and `enabled: true` to `Semantics` (and `mixed:` for the third state). Android makes it a `CheckBox`. On iOS Flutter stands a native switch in for it, so VoiceOver reads "switch button, on" or "off" and never says checkbox; the mixed state is read as "off". Without `enabled: true` VoiceOver adds "dimmed". Do not add a `value:` for the state: iOS ignores it here, and TalkBack reads it as well as the state.

Docs: [SemanticsProperties.checked](https://api.flutter.dev/flutter/semantics/SemanticsProperties/checked.html), [SemanticsProperties.enabled](https://api.flutter.dev/flutter/semantics/SemanticsProperties/enabled.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html), [SemanticsProperties.mixed](https://api.flutter.dev/flutter/semantics/SemanticsProperties/mixed.html), [SemanticsProperties.value](https://api.flutter.dev/flutter/semantics/SemanticsProperties/value.html)

## Why

The web says "ticked, tickbox" and announces "unticked" on toggle. iOS 17's toggle trait is announced as "switch button", so an iOS checkbox never sounds like a checkbox, though checked, unchecked and mixed are all spoken from the value. On Android the native `CheckBox` is exact: "ticked, tick box", then "not ticked" at once on toggle. A Compose `toggleable` with the checkbox role is not: TalkBack 17 said "ticked" when checked, nothing at all when unchecked, and only beeped on toggle. A custom Views node made checkable through a delegate behaved the same way, even with the `CheckBox` class name, so the real widget is the difference. Adding a state description for both states fixed the Compose checkbox: it then announced "not ticked" on toggle like the web, which is why the Compose cell is rated on that form. Flutter does something else again on iOS: it stands a native switch in for a checked node, so VoiceOver reads "switch button, on" or "off", reads the mixed state as "off", and ignores a `value:`. An earlier note here, taken from a UIKit re-creation of Flutter's tree, said VoiceOver read a value of "1" or "0"; Flutter 3.50 itself does not.

## Tested by hand

Every result below is a person's own test with a real screen reader. The tests are in [tests.md](tests.md).

| Where | What was said | Tested |
| --- | --- | --- |
| Web example, Safari on the Mac | [results/web.md](results/web.md) | 21 Nov 2026 |
| ARIA SwiftUI, iPhone | [results/swiftui.md](results/swiftui.md) | 21 Nov 2026 |
| ARIA UIKit, iPhone | [results/uikit.md](results/uikit.md) | 21 Nov 2026 |
| ARIA RN, iPhone | [results/react-native-ios.md](results/react-native-ios.md) | 21 Nov 2026 |
| ARIA Flutter, iPhone | [results/flutter-ios.md](results/flutter-ios.md) | 21 Nov 2026 |
| ARIA Compose, Pixel | [results/compose.md](results/compose.md) | 21 Nov 2026 |
| ARIA Views, Pixel | [results/views.md](results/views.md) | 21 Nov 2026 |
| ARIA RN, Pixel | [results/react-native-android.md](results/react-native-android.md) | 21 Nov 2026 |
| ARIA Flutter, Pixel | [results/flutter-android.md](results/flutter-android.md) | 21 Nov 2026 |

Earlier listening notes and the machine's recordings for this attribute are in the archive, on its [old evidence page](../../archive/before-reset/dist/evidence/aria-checked.md). They have not been checked against these tests.

Source: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state).

Back to [all attributes](../README.md).
