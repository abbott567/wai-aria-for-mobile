# `aria-checked`

**On the web:** The checked, unchecked or mixed state of a checkbox-like control, announced on focus and on change.

A web screen reader said: "Agree to terms ticked tickbox, then unticked"

**In short:** A checked state. Real on Android Views and the web; a switch on iOS; silent when unchecked in Compose.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Toggle button trait with a value.** On iOS 17 and later, add the `.toggleButton` trait and set `accessibilityValue` to "checked", "unchecked" or "mixed", updating it on change. VoiceOver reads "Agree to terms, switch button, checked" and announces the new value on toggle. It will say "switch button", never "checkbox".

Docs: [UIAccessibilityTraits.toggleButton](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/togglebutton), [accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue)

**Before iOS 17.** On iOS 16 and earlier there is no toggle trait. Give the control the `.button` trait and set `accessibilityValue` to "checked", "unchecked" or "mixed", updating it on change. VoiceOver reads "Agree to terms, checked, button" and announces the new value on toggle; the user is not told it is a toggle, but the state is read.

Docs: [UIAccessibilityTraits.button](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/button), [accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue)

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Toggle trait with a value.** Add `.accessibilityAddTraits(.isToggle)` and `.accessibilityValue(isChecked ? "checked" : "unchecked")` to the control, with "mixed" for the third state. VoiceOver reads "Agree to terms, switch button, checked".

Docs: [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isToggle](https://developer.apple.com/documentation/swiftui/accessibilitytraits/istoggle), [accessibilityValue](https://developer.apple.com/documentation/swiftui/view/accessibilityvalue(_:))

**Use Toggle.** If a system control fits, `Toggle` does this itself, read as "switch button, on".

Docs: [Toggle](https://developer.apple.com/documentation/swiftui/toggle)

What the user hears with VoiceOver: "Agree to terms, Switch button, checked, then Unchecked"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use the CheckBox widget.** Use a `CheckBox` (or `MaterialCheckBox`). TalkBack reads "ticked, Agree to terms, tick box" and announces "not ticked" at the moment it is toggled.

Docs: [CheckBox](https://developer.android.com/reference/android/widget/CheckBox), [MaterialCheckBox](https://developer.android.com/reference/com/google/android/material/checkbox/MaterialCheckBox)

**Custom view.** For a custom view, set the node's class name to `android.widget.CheckBox` with `isCheckable = true` and `isChecked` through an accessibility delegate, and also call `ViewCompat.setStateDescription(view, "not ticked")` when unchecked. TalkBack read the checked custom node as "ticked, tick box" but said nothing for the unchecked state and nothing on toggle even with the class name, so the state description is what makes the unchecked state audible. The `CheckBox` widget needs none of this.

Docs: [CheckBox](https://developer.android.com/reference/android/widget/CheckBox), [AccessibilityNodeInfoCompat.setCheckable](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setCheckable(boolean)), [AccessibilityNodeInfoCompat.setChecked](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setChecked(boolean)), [ViewCompat.setStateDescription](https://developer.android.com/reference/androidx/core/view/ViewCompat#setStateDescription(android.view.View,java.lang.CharSequence))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Checkbox role with a state description.** Use `Modifier.toggleable(value = checked, role = Role.Checkbox, onValueChange = ...)` on the row and set `stateDescription = if (checked) "ticked" else "not ticked"` in the same semantics. With the state description TalkBack reads "ticked, Agree to terms, tick box", announces "not ticked" at the moment it is toggled, and reads "not ticked" on return, the same as the web. Without it TalkBack 17 says nothing for the unchecked state and only beeps on toggle.

Docs: [toggleable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/selection/package-summary), [role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)

**Embed a Views CheckBox.** Where the state matters most, an `AndroidView` wrapping a `CheckBox` gives the native behaviour, including the change announcement.

Docs: [AndroidView](https://developer.android.com/reference/kotlin/androidx/compose/ui/viewinterop/package-summary)

What the user hears with TalkBack: "ticked, Agree to terms, tick box; not ticked announced on toggle (Compose with a state description, or a Views CheckBox)"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Set the checked state.** Add `aria-checked={value}` (or `accessibilityState={{ checked }}`), with `"mixed"` accepted. Android gets a checkable node; iOS reads "checked", "unchecked" or "mixed" as value text after the role.

Docs: [aria-checked](https://reactnative.dev/docs/accessibility#aria-checked), [accessibilityState](https://reactnative.dev/docs/accessibility#accessibilitystate)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Set checked, and a value for iOS.** Pass `checked:` to `Semantics` (and `mixed:` for the third state). Android makes it a `CheckBox`. On iOS the bridge gives VoiceOver a value of "1" or "0", which it reads out literally, so also pass `value: "checked"` or `"unchecked"`.

Docs: [SemanticsProperties.checked](https://api.flutter.dev/flutter/semantics/SemanticsProperties/checked.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html), [SemanticsProperties.mixed](https://api.flutter.dev/flutter/semantics/SemanticsProperties/mixed.html), [SemanticsProperties.value](https://api.flutter.dev/flutter/semantics/SemanticsProperties/value.html)

## Why

The web says "ticked, tickbox" and announces "unticked" on toggle. iOS 17's toggle trait is announced as "switch button", so an iOS checkbox never sounds like a checkbox, though checked, unchecked and mixed are all spoken from the value. On Android the native `CheckBox` is exact: "ticked, tick box", then "not ticked" at once on toggle. A Compose `toggleable` with the checkbox role is not: TalkBack 17 said "ticked" when checked, nothing at all when unchecked, and only beeped on toggle. A custom Views node made checkable through a delegate behaved the same way, even with the `CheckBox` class name, so the real widget is the difference. Adding a state description for both states fixed the Compose checkbox: it then announced "not ticked" on toggle like the web, which is why the Compose cell is rated on that form. Flutter builds the same tree as UIKit's button plus a value of "1" or "0", which VoiceOver reads out literally.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Exact | Exact | Partial | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 6 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 6. aria-checked
A custom checkbox that is checked, and one that is mixed.
Agree to terms ticked tickbox
Select all mixed tickbox
end of 6. aria-checked region
[activation run on "Agree to terms"]
[focused] Agree to terms ticked tickbox
[activated] unticked Agree to terms tickbox
[moved away and back] Agree to terms unticked tickbox
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
6. aria-checked, Heading.
Agree to terms, Switch button, checked, Double-tap to toggle setting.
Select all, Switch button, mixed, Double-tap to toggle setting.
Agree to terms (UlKit), Switch button checked, Double-tap to toggle setting.
Agree to terms (UlKit), Switch button checked,, Double-tap to toggle setting.
[activation run on "Agree to terms"]
[focused] Agree to terms, Switch button, checked, Double-tap to toggle setting.
[activated] Agree to terms, Switch button, checked,,Double-tap to toggle setting.
[moved away and back] Agree to terms, Switch button, checked, , Double-tap to toggle setting.
[activation run on "Agree to terms (UIKit)"]
[focused] Agree to terms (UlKit), Switch button checked, Double-tap to toggle setting.
[activated] Agree to terms (UlKit), Switch button checked,, Double-tap to toggle setting.
[moved away and back] Agree to terms (UlKit), Switch button checked,, Double-tap to toggle setting.
[activation run on "Agree to terms (UIKit, before iOS 17)"]
[focused] Agree to terms (UlKit, before iOS 17), checked, Button
[activated] Agree to terms (UlKit, before iOS 17), checked, Button
[moved away and back] Agree to terms (UlKit, before iOS 17), checked, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
6. aria-checked. Heading
(hint) Double-tap to toggle.
ticked. Agree to terms. Tick box
(hint) Double-tap to toggle.
Partially ticked. Select all. Tick box
(hint) Double-tap to toggle.
ticked. Agree to terms (Views, custom). Tick box
[activation run on "Agree to terms"]
[focused] ticked. Agree to terms. Tick box
[activated] not ticked=5
not ticked=5
[moved away] 3. aria-describedby. Heading
[back] (hint) Double-tap to toggle.
not ticked. Agree to terms. Tick box
[activation run on "Agree to terms (Views, custom)"]
[focused] ticked. Agree to terms (Views, custom). Tick box
[activated] not ticked=5
[moved away] 3. aria-describedby. Heading
[back] (hint) Double-tap to toggle.
not ticked. Agree to terms (Views, custom). Tick box
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 1 Oct 2026: "Agree to terms, switch button, checked, double tap to toggle setting" for the `.toggleButton` trait + value; activation said "Checked" and the value never changed because the probe had no handler, fixed afterwards, after which activation said "Unchecked"
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Agree to terms (UIKit, before iOS 17), checked, Button" for the `.button` trait with a value
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, by ear with the Caption Panel, rebuilt probe: after a double tap on the `.toggleButton` control "Unchecked", then "Checked", the value alone; for the `.button` trait with a value "Agree to terms (UIKit, before iOS 17), Unchecked", then "Agree to terms (UIKit, before iOS 17), Checked", label and value together
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 1 Oct 2026: "Agree to terms, switch button, checked, double tap to toggle setting" for `.isToggle` + value; on toggle "Unchecked"; on return "Agree to terms, switch button, unchecked, double tap to toggle setting". Mixed: "Select all, switch button, mixed, double tap to toggle setting" and "Mixed" on activation, the value being the probe's own string
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Ticked, agree to terms, views, custom checkable, double tap to toggle" for a `TextView` whose node was made checkable and checked through a delegate; a double tap gave only a beep because the probe's click event carried no checked flag, fixed afterwards
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026, after the fix: "Agree to terms views custom checkable, double tap to toggle" with no state, and only a beep on double tap. A node dump showed the node checkable and unchecked at that moment, so the taps had worked; TalkBack 17 simply says nothing for an unchecked custom checkable node, on focus or on change, while saying "Ticked" when it is checked
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "ticked, Agree to terms (Views, custom), tick box" for a custom node with the `CheckBox` class name; on toggle nothing; on return "Agree to terms (Views, custom), tick box" with no state
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe, with `setStateDescription` added to the custom node: on toggle "not ticked" at once; on return "not ticked, Agree to terms (Views, custom), tick box"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Ticked, agree to terms, tickbox, double tap to toggle" for `toggleable(role = Checkbox)`; on toggle only a muted beep; on return "Agree to terms, tickbox, double tap to toggle" with no unticked state spoken. Mixed: "Partially ticked, select all mixed, tickbox, double tap to toggle" for `triStateToggleable(Indeterminate)`, unchanged on activation by design
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "ticked, Agree to terms, tick box" for `toggleable(role = Checkbox)` with `stateDescription`; on toggle "not ticked" at once; on return "not ticked, Agree to terms, tick box"
- **Flutter:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Agree to terms, 1, button", then "Agree to terms, 0" on activation, for a UIKit re-creation of the tree Flutter's bridge builds
- **Web:** Safari on macOS with VoiceOver, 1 Oct 2026: "ticked, tickbox, agree to terms, ticked, tickbox"; "white rectangle, select all, mixed, tickbox" where the rectangle was an unhidden glyph in the probe; neither responded to Space or Enter because the probe lacked a key handler, fixed afterwards, after which Space gave "unticked"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Agree to terms ticked tickbox"; after activation "unticked Agree to terms tickbox" at once; on return "Agree to terms unticked tickbox"

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
