# `checkbox`

**On the web:** A control with a checked, unchecked or mixed state.

A web screen reader said: "Send me updates ticked tickbox"

**In short:** A checkbox. Exact in Android Views and, with a state description, in Compose; a switch on iOS.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Toggle button trait with a value.** On iOS 17 and later add the `.toggleButton` trait and set `accessibilityValue` to "checked" or "unchecked". VoiceOver reads "Send me updates, switch button, checked"; it never says checkbox.

Docs: [UIAccessibilityTraits.toggleButton](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/togglebutton), [accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue)

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use Toggle.** Use `Toggle`; VoiceOver reads "switch button, on".

Docs: [Toggle](https://developer.apple.com/documentation/swiftui/toggle)

**Custom control.** Add `.accessibilityAddTraits(.isToggle)` and `.accessibilityValue(checked ? "checked" : "unchecked")`.

Docs: [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isToggle](https://developer.apple.com/documentation/swiftui/accessibilitytraits/istoggle), [accessibilityValue](https://developer.apple.com/documentation/swiftui/view/accessibilityvalue(_:))

What the user hears with VoiceOver: "Send me updates, Switch button, on"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use CheckBox.** Use the `CheckBox` widget. TalkBack reads "ticked, Send me updates, tick box" and says "not ticked" at once when toggled.

Docs: [CheckBox](https://developer.android.com/reference/android/widget/CheckBox)

**Custom view.** For a custom view, set the node's class name to `android.widget.CheckBox` with `isCheckable` and `isChecked` through a delegate, and call `ViewCompat.setStateDescription(view, "not ticked")` when unchecked; the class name alone left the unchecked state silent. The `CheckBox` widget needs none of this.

Docs: [CheckBox](https://developer.android.com/reference/android/widget/CheckBox), [AccessibilityNodeInfoCompat.setCheckable](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setCheckable(boolean)), [AccessibilityNodeInfoCompat.setChecked](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setChecked(boolean)), [ViewCompat.setStateDescription](https://developer.android.com/reference/androidx/core/view/ViewCompat#setStateDescription(android.view.View,java.lang.CharSequence))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Checkbox role plus a state description.** Use `Modifier.toggleable(value = checked, role = Role.Checkbox, onValueChange = ...)` and set `stateDescription = if (checked) "ticked" else "not ticked"` in the same semantics. TalkBack then reads "ticked, Send me updates, tick box", announces "not ticked" at the moment it is toggled, and reads the state on return, the same as the web. Without the state description TalkBack 17 is silent for the unchecked state.

Docs: [toggleable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/selection/package-summary), [role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)

**Embed a Views CheckBox.** Where the state matters most, wrap a `CheckBox` in `AndroidView` to get the native announcements.

Docs: [AndroidView](https://developer.android.com/reference/kotlin/androidx/compose/ui/viewinterop/package-summary)

What the user hears with TalkBack: "ticked, Send me updates, tick box"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Checkbox role with a checked state.** Set `role="checkbox"` and `accessibilityState={{ checked }}`. iOS reads "checkbox" and the state as value text.

Docs: [role](https://reactnative.dev/docs/accessibility#role), [accessibilityState](https://reactnative.dev/docs/accessibility#accessibilitystate)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Set checked, and a value for iOS.** Pass `checked:` to `Semantics`, and `value: "checked"` or `"unchecked"` so VoiceOver does not read the bridge's "1" or "0".

Docs: [SemanticsProperties.checked](https://api.flutter.dev/flutter/semantics/SemanticsProperties/checked.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html), [SemanticsProperties.value](https://api.flutter.dev/flutter/semantics/SemanticsProperties/value.html)

## Why

The web says "ticked tickbox" and "unticked" on toggle. The Android `CheckBox` matched it. iOS has no checkbox role: `Toggle` and the toggle trait are both spoken as "switch button" with "on" or "checked". Compose's checkbox role on its own is the weak one: "ticked" when checked, nothing when unchecked, a beep on toggle. With a state description for both states it matched the web: "not ticked" announced at once on toggle and read on return.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Exact | Exact | Partial | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 24 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 24. checkbox
Send me updates ticked tickbox
 Send me updates
end of 24. checkbox region
[activation run on "Send me updates"]
[focused] Send me updates ticked tickbox
[activated] unticked Send me updates tickbox
[moved away and back] Send me updates unticked tickbox
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
24. checkbox, Heading
Send me updates (Toggle), Switch button, on, Double-tap to toggle setting.
Send me updates, Switch button, checked, Double-tap to toggle setting.
Send me updates (UlKit), Switch button checked, Double-tap to toggle setting.
[activation run on "Send me updates"]
[focused] Send me updates (Toggle), Switch button, on, Double-tap to toggle setting.
[activated] Send me updates (Toggle), Switch button, on,, Double-tap to toggle setting.
[moved away and back] Send me updates (Toggle), Switch button, on,, Double-tap to toggle setting.
[activation run on "Send me updates (Toggle)"]
[focused] Send me updates (Toggle), Switch button, on, Double-tap to toggle setting.
[activated] Send me updates (Toggle), Switch button, on,, Double-tap to toggle setting.
[moved away and back] Send me updates (Toggle), Switch button, on,, Double-tap to toggle setting.
[activation run on "Send me updates (UIKit)"]
[focused] Send me updates (UlKit), Switch button checked, Double-tap to toggle setting.
[activated] Send me updates (UlKit), Switch button checked,, Double-tap to toggle setting.
[moved away and back] Send me updates (UlKit), Switch button checked,, Double-tap to toggle setting.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
24. checkbox. Heading
(hint) Double-tap to toggle.
ticked. Send me updates. Tick box
(hint) Double-tap to toggle.
ticked. Send me updates (Views). Tick box
[activation run on "Send me updates"]
[focused] ticked. Send me updates. Tick box
[activated] not ticked=5
not ticked=5
[moved away] Welcome to the tour (Views). Slide
[back] (hint) Double-tap to toggle.
not ticked. Send me updates. Tick box
[activation run on "Send me updates (Views)"]
[focused] ticked. Send me updates (Views). Tick box
[activated] not ticked
not ticked=5
[moved away] Welcome to the tour (Views). Slide
[back] (hint) Double-tap to toggle.
not ticked. Send me updates (Views). Tick box
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Send me updates (UIKit), Switch button, checked"
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, by ear with the Caption Panel, rebuilt probe: after a double tap "Unchecked", then "Checked", the value alone
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Send me updates (Toggle), Switch button, on, Double-tap to toggle setting." for `Toggle`; "Send me updates, Switch button, checked, Double-tap to toggle setting." for `.isToggle` + value
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ticked, Send me updates (Views), tick box" for a `CheckBox` widget; a click was followed at once by "not ticked"; on return "not ticked, Send me updates (Views), tick box"
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: a custom checkable node with the `CheckBox` class name and a state description announced "not ticked" on toggle
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ticked, Send me updates, tick box" for `toggleable(role = Checkbox)`; a click said nothing; on return "Send me updates, tick box" with no state
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "ticked, Send me updates, tick box" with a state description; on toggle "not ticked" at once; on return "not ticked, Send me updates, tick box"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Send me updates ticked tickbox"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Send me updates ticked tickbox"; after activation "unticked Send me updates tickbox" at once

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [Roles](../roles.md)
