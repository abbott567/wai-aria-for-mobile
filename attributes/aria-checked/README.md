# `aria-checked`

## Why

A checkbox should programmatically convey when its state is checked, unchecked or indeterminate. If it does not, it is completely unusable for non-sighted people. Its state has to be announced when they target it, and again when changing it.

## Overview

**On the web:** The checked, unchecked or mixed state of a checkbox-like control, announced on focus and on change.

**On mobile:** Android can match the web. On iOS, UIKit, SwiftUI and Flutter announce a checkbox as a switch button. React Native announces a checkbox on both phones, but says nothing on Android at the moment it changes.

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

The specification adds one thing.

1. `mixed` is not supported on radio buttons, menu item radios or switches, where it is to be treated as `false`.

## Test examples

Every test app has an example for the values `true`, `false`, `mixed` and not set.

1. **Ticked or not ticked** (`aria-checked="true"` and `aria-checked="false"`): "Agree to terms", a checkbox that starts ticked. Each press unticks or ticks it. Its state should be announced when it is reached, and again each time it changes.

2. **Half ticked** (`aria-checked="mixed"`): "Select all", a checkbox that starts half ticked. A press ticks it, and after that it ticks and unticks like the first. Half ticked should be announced, and so should the change out of it.

3. **Not set** (the default): "Read the terms", a plain button that cannot be ticked. It should be announced as a button, with nothing about being ticked.

Every app also shows a mistake, under the caption "Don't: leave the state off": "Remember me", a checkbox with a tick drawn on it but no state given to the screen reader, so that what goes wrong can be heard.

## Developer guidance

Each option below is guidance on how to implement similar behaviours to `aria-checked` on each mobile framework. Every "Do" example is the code in the test app for that framework. What a screen reader announces is quoted from the [test results](#test-results).

### iOS

#### UIKit

**Similar**: It can be done, but VoiceOver announces a switch button, never a checkbox.

Add the `.toggleButton` trait and set `accessibilityValue` to "checked", "unchecked" or "mixed", changing it whenever the state changes.

**Ticked or not ticked**

VoiceOver announces "Agree to terms, switch button checked, double tap to toggle setting". After a double tap it announces "Unchecked", and after another, "Checked".

Do:
```swift
let agree = UIButton(type: .system)
agree.setTitle("Agree to terms", for: .normal)
agree.setImage(UIImage(systemName: "checkmark.square"), for: .normal)
agree.accessibilityTraits = [.toggleButton]
agree.accessibilityValue = "checked"   // "unchecked" once it is unticked
```

**Half ticked**

VoiceOver announces "Select all, switch button mixed, double tap to toggle setting". After a double tap it announces "Checked", and after another, "Unchecked".

Do:
```swift
let selectAll = UIButton(type: .system)
selectAll.setTitle("Select all", for: .normal)
selectAll.setImage(UIImage(systemName: "minus.square"), for: .normal)
selectAll.accessibilityTraits = [.toggleButton]
selectAll.accessibilityValue = "mixed"   // "checked" or "unchecked" once it is pressed
```

**Not set**

VoiceOver announces "Read the terms, button", with nothing about being ticked. A double tap announces "Read the terms".

Do:
```swift
let read = UIButton(type: .system)
read.setTitle("Read the terms", for: .normal)
```

**Don't: leave the state off**

Do not draw a tick without giving its state. When tested in November 2026, VoiceOver announced only "Remember me, button", and a double tap announced "Remember me". The user is never told whether it is ticked.

Don't:
```swift
let remember = UIButton(type: .system)
remember.setTitle("Remember me", for: .normal)
remember.setImage(UIImage(systemName: "checkmark.square"), for: .normal)
```

Docs:
- [UIKit: UIAccessibilityTraits.toggleButton](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/togglebutton)
- [UIKit: accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue)

#### SwiftUI

**Similar**: It can be done, but VoiceOver announces a switch button, never a checkbox.

Add `.accessibilityAddTraits(.isToggle)` and set `.accessibilityValue()` to "checked", "unchecked" or "mixed".

**Ticked or not ticked**

VoiceOver announces "Agree to terms, switch button checked, double tap to toggle setting". After a double tap it announces "Unchecked", and after another, "Checked".

Do:
```swift
Button { agreed.toggle() } label: {
    Label("Agree to terms", systemImage: agreed ? "checkmark.square" : "square")
}
.accessibilityAddTraits(.isToggle)
.accessibilityValue(agreed ? "checked" : "unchecked")
```

**Half ticked**

`selectAll` starts as `nil`, which stands for half ticked. VoiceOver announces "Select all, switch button mixed, double tap to toggle setting". After a double tap it announces "Checked", and after another, "Unchecked".

Do:
```swift
Button { selectAll = !(selectAll ?? false) } label: {
    Label("Select all", systemImage: selectAll == nil ? "minus.square" : (selectAll! ? "checkmark.square" : "square"))
}
.accessibilityAddTraits(.isToggle)
.accessibilityValue(selectAll == nil ? "mixed" : (selectAll! ? "checked" : "unchecked"))
```

**Not set**

VoiceOver announces "Read the terms, button", with nothing about being ticked. A double tap announces "Read the terms".

Do:
```swift
Button("Read the terms") { }
```

**Don't: leave the state off**

Do not draw a tick without giving its state. When tested in November 2026, VoiceOver announced only "Remember me, button", and a double tap announced "Remember me". The user is never told whether it is ticked.

Don't:
```swift
Button { remember.toggle() } label: {
    Label("Remember me", systemImage: remember ? "checkmark.square" : "square")
}
```

Docs:
- [SwiftUI: accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:))
- [SwiftUI: AccessibilityTraits.isToggle](https://developer.apple.com/documentation/swiftui/accessibilitytraits/istoggle)
- [SwiftUI: accessibilityValue](https://developer.apple.com/documentation/swiftui/view/accessibilityvalue(_:))

### Android

#### Android Views

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-checked` on the web.

Use the `CheckBox` element. Android's own checkbox has no half-ticked state, so for "Select all" use Material's `MaterialCheckBox`, which has.

**Ticked or not ticked**

TalkBack announces "Ticked, Agree to terms, tickbox, double tap to toggle". After a double tap it announces "Not ticked", and after another, "Ticked".

Do:
```kotlin
CheckBox(context).apply {
    text = "Agree to terms"
    isChecked = true
}
```

**Half ticked**

TalkBack announces "Partially ticked, Select all, tickbox, double tap to toggle". After a double tap it announces "Select all, ticked", and after another, "Not ticked".

`MaterialCheckBox` needs a Material theme. The test app does not use one, so this checkbox is given one of its own, with `ContextThemeWrapper(context, R.style.Theme_Material3_Light)`.

Do:
```kotlin
MaterialCheckBox(context).apply {
    text = "Select all"
    checkedState = MaterialCheckBox.STATE_INDETERMINATE
}
```

**Not set**

TalkBack announces "Read the terms, button, double tap to activate", with nothing about being ticked.

Do:
```kotlin
Button(context).apply {
    text = "Read the terms"
}
```

**Don't: leave the state off**

Do not draw a tick on a clickable row without giving its state. When tested in November 2026, TalkBack announced only "Remember me, double tap to activate", and nothing when the tick changed.

Don't:
```kotlin
val tick = ImageView(context).apply {
    setImageResource(android.R.drawable.checkbox_on_background)
}
LinearLayout(context).apply {
    addView(tick)
    addView(TextView(context).apply { text = "Remember me" })
    setOnClickListener { /* swap the tick's image */ }
}
```

Docs:
- [Android Views: CheckBox](https://developer.android.com/reference/android/widget/CheckBox)
- [Android Views: MaterialCheckBox](https://developer.android.com/reference/com/google/android/material/checkbox/MaterialCheckBox)

#### Jetpack Compose

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-checked` on the web.

Use `Modifier.toggleable` with `Role.Checkbox`, and set a `stateDescription` for every state. For a half-ticked checkbox use `Modifier.triStateToggleable`.

**Ticked or not ticked**

TalkBack announces "Ticked, Agree to terms, tickbox, double tap to toggle". After a double tap it announces "Not ticked", and after another, "Ticked".

Do:
```kotlin
Row(
    Modifier
        .toggleable(value = agreed, role = Role.Checkbox, onValueChange = { agreed = it })
        .semantics { stateDescription = if (agreed) "ticked" else "not ticked" }
) {
    Checkbox(checked = agreed, onCheckedChange = null)
    Text("Agree to terms")
}
```

In an earlier test app, the same checkbox without the state description said nothing when it was unticked and only beeped when it changed. That has not been tested in the current app.

**Half ticked**

`selectAll` starts as `ToggleableState.Indeterminate`. TalkBack announces "Partially ticked, Select all, tickbox, double tap to toggle". After a double tap it announces "Select all, ticked", and after another, "Not ticked".

Do:
```kotlin
Row(
    Modifier
        .triStateToggleable(
            state = selectAll,
            role = Role.Checkbox,
            onClick = { selectAll = if (selectAll == ToggleableState.On) ToggleableState.Off else ToggleableState.On }
        )
        .semantics {
            stateDescription = when (selectAll) {
                ToggleableState.On -> "ticked"
                ToggleableState.Off -> "not ticked"
                else -> "partially ticked"
            }
        }
) {
    TriStateCheckbox(state = selectAll, onClick = null)
    Text("Select all")
}
```

**Not set**

TalkBack announces "Read the terms, button, double tap to activate", with nothing about being ticked.

Do:
```kotlin
Button(onClick = { }) {
    Text("Read the terms")
}
```

**Don't: leave the state off**

Do not make a checkbox only clickable. When tested in November 2026, TalkBack announced only "Remember me, double tap to activate", and nothing when the tick changed.

Don't:
```kotlin
Row(Modifier.clickable { rememberMe = !rememberMe }) {
    Checkbox(checked = rememberMe, onCheckedChange = null)
    Text("Remember me")
}
```

Docs:
- [Jetpack Compose: toggleable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/selection/package-summary)
- [Jetpack Compose: Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)
- [Jetpack Compose: stateDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

### React Native

**Similar**: It can be done, and both screen readers announce a checkbox. But on Android nothing is announced at the moment it changes, and a half-ticked checkbox still says "mixed" once it is ticked.

Give the control `role="checkbox"` and set `aria-checked` to `true`, `false` or `"mixed"`.

**Ticked or not ticked**

VoiceOver announces "Agree to terms, checkbox, checked". After a double tap it announces "Agree to terms, checkbox, unchecked", and after another, "Agree to terms, checkbox, checked".

TalkBack announces "Ticked, Agree to terms, tickbox, double tap to toggle". After a double tap it announces nothing. The new state is heard only when focus comes back to it: "Not ticked, Agree to terms, tickbox, double tap to toggle".

Do:
```tsx
<Pressable role="checkbox" aria-checked={agreed} onPress={() => setAgreed(!agreed)}>
  <Text>Agree to terms</Text>
</Pressable>
```

**Half ticked**

`selectAll` starts as `"mixed"`. VoiceOver announces "Select all, checkbox, mixed". After a double tap it announces "Select all, checkbox, checked", and after another, "Select all, checkbox, unchecked".

TalkBack announces "Select all, mixed, tickbox, double tap to activate". After a double tap it announces nothing. Coming back to it once it is ticked, TalkBack announces "Ticked, Select all, mixed, double tap to toggle": it still says "mixed" when it is no longer half ticked. React Native on Android adds the word "mixed" to the name of a half-ticked checkbox, and the word stays after the state changes. With `"mixed"`, give the control an `aria-label` as well.

Do:
```tsx
<Pressable
  role="checkbox"
  aria-checked={selectAll}
  aria-label="Select all"
  onPress={() => setSelectAll(selectAll !== true)}>
  <Text>Select all</Text>
</Pressable>
```

In an earlier test app, a mixed checkbox with no `aria-label` was announced by TalkBack as "mixed, tick box", with no name. That has not been tested in the current app.

**Not set**

VoiceOver announces "Read the terms, button", with nothing about being ticked. A double tap announces "Read the terms". TalkBack announces "Read the terms, button, double tap to activate".

Do:
```tsx
<Pressable role="button" onPress={readTerms}>
  <Text>Read the terms</Text>
</Pressable>
```

**Don't: leave the state off**

Do not draw a tick without giving its state. When tested in November 2026, VoiceOver announced only "Remember me", and TalkBack "Remember me, double tap to activate", even when the tick changed.

Don't:
```tsx
<Pressable onPress={() => setRemember(!remember)}>
  <Text aria-hidden>{remember ? '☑' : '☐'}</Text>
  <Text>Remember me</Text>
</Pressable>
```

Docs:
- [React Native: aria-checked](https://reactnative.dev/docs/accessibility#aria-checked)
- [React Native: role](https://reactnative.dev/docs/accessibility#role)
- [React Native: aria-label](https://reactnative.dev/docs/accessibility#aria-label)

### Flutter

**Similar**: It can be done, but on iOS VoiceOver announces a switch button that is on or off, never a checkbox. The half-ticked state is lost there: it is announced as "off", so a half-ticked checkbox tells the user it is not ticked at all.

Wrap the control in `Semantics` with `checked:` and `enabled: true`, and `mixed: true` for a half-ticked checkbox.

**Ticked or not ticked**

TalkBack announces "Ticked, Agree to terms, tickbox, double tap to toggle". After a double tap it announces "Not ticked", and after another, "Ticked".

VoiceOver announces "Agree to terms, switch button on, double tap to toggle setting". After a double tap it announces "Off", and after another, "On".

Do:
```dart
Semantics(
  checked: agreed,
  enabled: true,
  child: agreeToTerms,   // the visible checkbox
)
```

**Half ticked**

`selectAll` starts as `null`, which stands for half ticked. TalkBack announces "Partially ticked, Select all, tickbox, double tap to toggle". After a double tap it announces "Select all, ticked", and after another, "Not ticked".

VoiceOver announces "Select all, switch button off, double tap to toggle setting". It says "off" where it should say the checkbox is half ticked. After a double tap it announces "On", and after another, "Off".

Do:
```dart
Semantics(
  checked: selectAll ?? false,
  mixed: selectAll == null,
  enabled: true,
  child: selectAllCheckbox,   // the visible checkbox
)
```

**Not set**

TalkBack announces "Read the terms, button, double tap to activate", with nothing about being ticked. VoiceOver announces "Read the terms, button", and "Read the terms" after a double tap.

Do:
```dart
Semantics(
  button: true,
  child: readTheTerms,   // the visible button
)
```

**Don't: leave the state off**

Do not draw a tick without giving its state. When tested in November 2026, TalkBack announced only "Remember me, double tap to activate", and VoiceOver "Remember me", and neither said anything when the tick changed.

Don't:
```dart
GestureDetector(
  onTap: () => setState(() => remember = !remember),
  child: rememberMe,   // the visible checkbox, with its tick drawn
)
```

Docs:
- [Flutter: Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)
- [Flutter: SemanticsProperties.checked](https://api.flutter.dev/flutter/semantics/SemanticsProperties/checked.html)
- [Flutter: SemanticsProperties.mixed](https://api.flutter.dev/flutter/semantics/SemanticsProperties/mixed.html)
- [Flutter: SemanticsProperties.enabled](https://api.flutter.dev/flutter/semantics/SemanticsProperties/enabled.html)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](tests.md), and what was announced in each place is in its results file.

The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Web, macOS, Safari, VoiceOver | [results/web.md](results/web.md) | 23 Nov 2026 |
| iOS, SwiftUI, VoiceOver | [results/swiftui.md](results/swiftui.md) | 23 Nov 2026 |
| iOS, UIKit, VoiceOver | [results/uikit.md](results/uikit.md) | 23 Nov 2026 |
| iOS, React Native, VoiceOver | [results/react-native-ios.md](results/react-native-ios.md) | 23 Nov 2026 |
| iOS, Flutter, VoiceOver | [results/flutter-ios.md](results/flutter-ios.md) | 23 Nov 2026 |
| Android, Jetpack Compose, TalkBack | [results/compose.md](results/compose.md) | 23 Nov 2026 |
| Android, Android Views, TalkBack | [results/views.md](results/views.md) | 23 Nov 2026 |
| Android, React Native, TalkBack | [results/react-native-android.md](results/react-native-android.md) | 23 Nov 2026 |
| Android, Flutter, TalkBack | [results/flutter-android.md](results/flutter-android.md) | 23 Nov 2026 |

The results from 21 November 2026, for the examples the apps showed then, are in the repository's history.

Source: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state).

Back to [all attributes](../README.md).
