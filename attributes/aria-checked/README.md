# `aria-checked`

## Why

A checkbox is no use to someone who cannot see whether it is ticked. Its state has to be announced when they reach it, and again when it changes.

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

The test examples for `aria-checked` have not been agreed yet. This is what the test apps show today:

1. **Agree to terms**: A checkbox that starts ticked, and becomes unticked when it is pressed. It covers `true` and `false`.

2. **Select all**: A half-ticked checkbox, which does not change when it is pressed. It covers `mixed`.

The UIKit and Android Views apps have no "Select all", so `mixed` has never been tested there. Each of them shows two ways to build "Agree to terms" instead, under its own captions.

## Developer guidance

Each option below is guidance on how to implement similar behaviours to `aria-checked` on each mobile framework. Every "Do" example is the code in the test app for that framework. What a screen reader announces is quoted from the [test results](#test-results).

### iOS

#### UIKit

**Similar**: It can be done, but VoiceOver announces a switch button, never a checkbox.

Add the `.toggleButton` trait and set `accessibilityValue` to "checked" or "unchecked", changing it whenever the state changes. The half-ticked state has not been tested in UIKit.

**Toggle button trait with a value**

VoiceOver announces "Agree to terms, switch button checked, double tap to toggle setting". After a double tap it announces "Unchecked".

Do:
```swift
let agree = UIButton(type: .system)
agree.setTitle("Agree to terms", for: .normal)
agree.accessibilityTraits = [.toggleButton]
agree.accessibilityValue = "checked"   // "unchecked" once it is unticked
```

**Before iOS 17**

On iOS 16 and earlier there is no toggle trait. Use the `.button` trait with the same value. The user is not told it is a toggle, but the state is read.

VoiceOver announces "Agree to terms, checked, button". After a double tap it announces "Agree to terms, unchecked".

Do:
```swift
agree.accessibilityTraits = [.button]
agree.accessibilityValue = "checked"   // "unchecked" once it is unticked
```

Docs:
- [UIKit: UIAccessibilityTraits.toggleButton](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/togglebutton)
- [UIKit: UIAccessibilityTraits.button](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/button)
- [UIKit: accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue)

#### SwiftUI

**Similar**: It can be done, but VoiceOver announces a switch button, never a checkbox.

Add `.accessibilityAddTraits(.isToggle)` and set `.accessibilityValue()` to "checked", "unchecked" or "mixed".

**Agree to terms**

VoiceOver announces "Agree to terms, switch button checked, double tap to toggle setting". After a double tap it announces "Unchecked".

Do:
```swift
Button { agreed.toggle() } label: {
    Label("Agree to terms", systemImage: agreed ? "checkmark.square" : "square")
}
.accessibilityAddTraits(.isToggle)
.accessibilityValue(agreed ? "checked" : "unchecked")
```

**Select all**

VoiceOver announces "Select all, switch button mixed, double tap to toggle setting". After a double tap it announces "Mixed".

Do:
```swift
Button { } label: {
    Label("Select all", systemImage: "minus.square")
}
.accessibilityAddTraits(.isToggle)
.accessibilityValue("mixed")
```

Docs:
- [SwiftUI: accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:))
- [SwiftUI: AccessibilityTraits.isToggle](https://developer.apple.com/documentation/swiftui/accessibilitytraits/istoggle)
- [SwiftUI: accessibilityValue](https://developer.apple.com/documentation/swiftui/view/accessibilityvalue(_:))

### Android

#### Android Views

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-checked` on the web.

Use the `CheckBox` element. A custom element can be made to announce the same way, but needs three things set by hand. The half-ticked state has not been tested in Android Views.

**Use the CheckBox widget**

TalkBack announces "Ticked, Agree to terms, tick box, double tap to toggle". After a double tap it announces "Not ticked".

Do:
```kotlin
CheckBox(context).apply {
    text = "Agree to terms"
    isChecked = true
}
```

**Custom view**

Give the element's node the `CheckBox` class name, make it checkable and checked, and set a state description whenever the state changes.

TalkBack announces exactly what it announces for the `CheckBox` element: "Ticked, Agree to terms, tick box, double tap to toggle", and "Not ticked" after a double tap.

Do:
```kotlin
ViewCompat.setAccessibilityDelegate(view, object : AccessibilityDelegateCompat() {
    override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfoCompat) {
        super.onInitializeAccessibilityNodeInfo(host, info)
        info.className = "android.widget.CheckBox"
        info.isCheckable = true
        info.isChecked = checked
    }
})

// whenever the state changes
ViewCompat.setStateDescription(view, if (checked) "ticked" else "not ticked")
```

In an earlier test app, a custom element without the state description said nothing when it was unticked and nothing when it changed. That has not been tested in the current app.

Docs:
- [Android Views: CheckBox](https://developer.android.com/reference/android/widget/CheckBox)
- [Android Views: AccessibilityNodeInfoCompat.setCheckable](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setCheckable(boolean))
- [Android Views: AccessibilityNodeInfoCompat.setChecked](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setChecked(boolean))
- [Android Views: ViewCompat.setStateDescription](https://developer.android.com/reference/androidx/core/view/ViewCompat#setStateDescription(android.view.View,java.lang.CharSequence))

#### Jetpack Compose

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-checked` on the web.

Use `Modifier.toggleable` with `Role.Checkbox`, and set a `stateDescription` for both states. For a half-ticked checkbox use `Modifier.triStateToggleable`.

**Agree to terms**

TalkBack announces "Ticked, Agree to terms, tick box, double tap to toggle". After a double tap it announces "Not ticked".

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

**Select all**

TalkBack announces "Partially ticked, Select all, tick box, double tap to toggle".

Do:
```kotlin
Row(
    Modifier.triStateToggleable(state = ToggleableState.Indeterminate, role = Role.Checkbox, onClick = { })
) {
    TriStateCheckbox(state = ToggleableState.Indeterminate, onClick = null)
    Text("Select all")
}
```

Docs:
- [Jetpack Compose: toggleable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/selection/package-summary)
- [Jetpack Compose: Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)
- [Jetpack Compose: stateDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

### React Native

**Similar**: It can be done, and both screen readers announce a checkbox. But on Android nothing is announced at the moment it changes.

Give the control `role="checkbox"` and set `aria-checked` to `true`, `false` or `"mixed"`.

**Agree to terms**

VoiceOver announces "Agree to terms, checkbox, checked". After a double tap it announces "Agree to terms, checkbox, unchecked".

TalkBack announces "Ticked, Agree to terms, tick box, double tap to toggle". After a double tap it announces nothing. The new state is read only when focus comes back to it: "Not ticked, Agree to terms, tick box, double tap to toggle".

Do:
```tsx
<Pressable role="checkbox" aria-checked={agreed} onPress={() => setAgreed(!agreed)}>
  <Text>Agree to terms</Text>
</Pressable>
```

**Select all**

With `"mixed"`, give the control an `aria-label` as well.

VoiceOver announces "Select all, checkbox, mixed". TalkBack announces "Select all, mixed, tick box, double tap to activate".

Do:
```tsx
<Pressable role="checkbox" aria-checked="mixed" aria-label="Select all" onPress={selectAll}>
  <Text>Select all</Text>
</Pressable>
```

In an earlier test app, a mixed checkbox with no `aria-label` was announced by TalkBack as "mixed, tick box", with no name. That has not been tested in the current app.

Docs:
- [React Native: aria-checked](https://reactnative.dev/docs/accessibility#aria-checked)
- [React Native: role](https://reactnative.dev/docs/accessibility#role)
- [React Native: aria-label](https://reactnative.dev/docs/accessibility#aria-label)

### Flutter

**Similar**: It can be done, but on iOS VoiceOver announces a switch button that is on or off, never a checkbox. The half-ticked state is lost there: it is announced as "off", so a half-ticked checkbox tells the user it is not ticked at all.

Wrap the control in `Semantics` with `checked:` and `enabled: true`, and `mixed: true` for a half-ticked checkbox.

**Agree to terms**

VoiceOver announces "Agree to terms, switch button, on, double tap to toggle setting". After a double tap it announces "Off".

TalkBack announces "Ticked, Agree to terms, tick box, double tap to toggle". After a double tap it announces "Agree to terms, not ticked".

Do:
```dart
Semantics(
  checked: agreed,
  enabled: true,
  child: agreeToTerms,   // the visible checkbox
)
```

**Select all**

TalkBack announces "Partially ticked, Select all, tick box, double tap to toggle".

VoiceOver announces "Select all, switch button, off, double tap to toggle setting". It says "off" where it should say the checkbox is half-ticked.

Do:
```dart
Semantics(
  checked: false,
  mixed: true,
  enabled: true,
  child: selectAll,   // the visible checkbox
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
| Web, macOS, Safari, VoiceOver | [results/web.md](results/web.md) | 21 Nov 2026 |
| iOS, SwiftUI, VoiceOver | [results/swiftui.md](results/swiftui.md) | 21 Nov 2026 |
| iOS, UIKit, VoiceOver | [results/uikit.md](results/uikit.md) | 21 Nov 2026 |
| iOS, React Native, VoiceOver | [results/react-native-ios.md](results/react-native-ios.md) | 21 Nov 2026 |
| iOS, Flutter, VoiceOver | [results/flutter-ios.md](results/flutter-ios.md) | 21 Nov 2026 |
| Android, Jetpack Compose, TalkBack | [results/compose.md](results/compose.md) | 21 Nov 2026 |
| Android, Android Views, TalkBack | [results/views.md](results/views.md) | 21 Nov 2026 |
| Android, React Native, TalkBack | [results/react-native-android.md](results/react-native-android.md) | 21 Nov 2026 |
| Android, Flutter, TalkBack | [results/flutter-android.md](results/flutter-android.md) | 21 Nov 2026 |

Source: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state).

Back to [all attributes](../README.md).
