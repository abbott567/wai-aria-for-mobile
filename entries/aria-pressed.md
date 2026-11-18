# `aria-pressed`

**On the web:** Marks a toggle button as pressed, so the user hears a button with an on/off state rather than a checkbox.

A web screen reader said: "Bold selected toggle button"

**In short:** A toggle button. Every platform folds it into checked or switch machinery.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Toggle button trait with On and Off.** On iOS 17 and later, add the `.toggleButton` trait and set `accessibilityValue` to "On" or "Off". VoiceOver reads "Bold, switch button, on". Before iOS 17, use the `.selected` trait for the pressed state.

Docs: [UIAccessibilityTraits.toggleButton](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/togglebutton), [accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue), [UIAccessibilityTraits.selected](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/selected)

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Toggle trait with On and Off.** Add `.accessibilityAddTraits(.isToggle)` and `.accessibilityValue(isOn ? "On" : "Off")`. VoiceOver reads "Bold, switch button, on".

Docs: [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isToggle](https://developer.apple.com/documentation/swiftui/accessibilitytraits/istoggle), [accessibilityValue](https://developer.apple.com/documentation/swiftui/view/accessibilityvalue(_:))

What the user hears with VoiceOver: "Bold, Switch button, On"

### Android

#### Android Views

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use ToggleButton.** Use a `ToggleButton` widget, or set `isCheckable` and `isChecked` on a custom node. TalkBack reads "Bold on, switch".

Docs: [ToggleButton](https://developer.android.com/reference/android/widget/ToggleButton), [AccessibilityNodeInfoCompat.setCheckable](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setCheckable(boolean)), [AccessibilityNodeInfoCompat.setChecked](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setChecked(boolean))

#### Jetpack Compose

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Toggleable with the switch role.** Use `Modifier.toggleable(value = isOn, role = Role.Switch, onValueChange = ...)`. TalkBack reads "On, Bold, switch" and announces "Off" when toggled. Prefer this to `Role.Checkbox`, whose unchecked state and change are silent on TalkBack 17.

Docs: [toggleable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/selection/package-summary), [role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Switch](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)

What the user hears with TalkBack: "On, Bold, switch; Bold off announced on toggle (Compose with the switch role)"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Toggle button role with a checked state.** Set `accessibilityRole="togglebutton"` and `accessibilityState={{ checked: isOn }}`.

Docs: [accessibilityRole](https://reactnative.dev/docs/accessibility#accessibilityrole), [accessibilityState](https://reactnative.dev/docs/accessibility#accessibilitystate)

### Flutter

#### Flutter

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Set toggled.** Pass `toggled:` to `Semantics`. Android makes it a switch and iOS uses a native switch proxy, so both read it as a switch with its state.

Docs: [SemanticsProperties.toggled](https://api.flutter.dev/flutter/semantics/SemanticsProperties/toggled.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## Why

The web says "Bold selected toggle button". iOS says "Bold, Switch button, On"; Compose's icon toggle is "ticked, capital B, tick box" and goes silent when off; the Views `ToggleButton` is "Bold on, switch". Nothing native says pressed, so the user hears a checkbox or a switch where the web has a toggle button.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | Partial | **Partial** |

## Screen reader output

Verbatim from the saved runs, section 8 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 8. aria-pressed
A toggle button that is pressed.
Bold selected toggle button
end of 8. aria-pressed region
[activation run on "Bold"]
[focused] Bold selected toggle button
[activated] Bold toggle button
[moved away and back] Bold toggle button
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
8. aria-pressed, Heading.
Bold, Switch button, On, Double-tap to toggle setting.
Bold (UlKit), Switch button On, Double-tap to toggle setting.
[activation run on "Bold"]
[focused] Bold, Switch button, On, Double-tap to toggle setting.
[activated] Bold, Switch button, On,, Double-tap to toggle setting.
[moved away and back] Bold, Switch button, On,, Double-tap to toggle setting.
[activation run on "Bold (UIKit)"]
[focused] Bold (UlKit), Switch button On, Double-tap to toggle setting.
[activated] Bold (UlKit), Switch button On,, Double-tap to toggle setting.
[moved away and back] Bold (UlKit), Switch button On,, Double-tap to toggle setting.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
8. aria-pressed. Heading
(hint) Double-tap to activate.. Actions available; use Tap with three fingers to view.
collapsed. Collapsed
(hint) Double-tap to toggle.
On. capital B. Bold. Switch
(hint) Double-tap to toggle.
Bold on. Switch
[activation run on "Bold"]
[focused] Bold on. Switch
[activated] Bold off
BOLD OFF=5
Bold off=5
[moved away] (hint) Double-tap to activate.. Actions available; use Tap with three fingers to view.
collapsed. Collapsed. Show details (announces the change). Button
[back] (hint) Double-tap to toggle.
Bold off. Switch
[activation run on "B"]
[focused] ticked. capital B. Tick box
[moved away] (hint) Double-tap to toggle.
ticked. Agree to terms (Views, custom checkable)
[back] (hint) Double-tap to toggle.
capital B. Tick box
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Bold (UIKit), Switch button, On, Double-tap to toggle setting." for the `.toggleButton` trait with a value
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, by ear with the Caption Panel, rebuilt probe: after a double tap "Off", then "On", the value alone
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Bold, Switch button, On, Double-tap to toggle setting." for `.isToggle` + value
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Bold on, switch" for a `ToggleButton` widget
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ticked, capital B, tick box" for Material 3's `FilledIconToggleButton`; a click said nothing, and on return the state was gone: "capital B, tick box"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "On, B, Bold, switch" for `toggleable(role = Switch)`; on toggle "Bold off" at once; on return "Bold off, switch"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Bold selected toggle button"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Bold selected toggle button"; after activation "Bold toggle button"

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
