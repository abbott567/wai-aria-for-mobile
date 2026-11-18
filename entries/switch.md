# `switch`

**On the web:** An on/off control.

A web screen reader said: "Notifications on switch"

**In short:** A switch. Exact everywhere except custom UIKit.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use UISwitch.** Use `UISwitch`. VoiceOver reads "Notifications, switch button, on". A custom view cannot get the switch wording; it can only be a toggle button.

Docs: [UISwitch](https://developer.apple.com/documentation/uikit/uiswitch)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use Toggle.** Use `Toggle`; VoiceOver reads "switch button, on".

Docs: [Toggle](https://developer.apple.com/documentation/swiftui/toggle)

What the user hears with VoiceOver: "Notifications, Switch button, on"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use Switch.** Use the `Switch` widget, or the `android.widget.Switch` class name on a custom checkable node. TalkBack reads "on, Notifications, switch".

Docs: [Switch](https://developer.android.com/reference/android/widget/Switch)

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use Switch or the switch role.** Use `Switch`, or `Modifier.toggleable(value = on, role = Role.Switch, onValueChange = ...)` on a custom row. TalkBack reads the switch and announces "Off" at once when toggled.

Docs: [Switch](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [toggleable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/selection/package-summary), [role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)

What the user hears with TalkBack: "On, Notifications, switch"

### React Native

#### React Native

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Switch role with a checked state.** Set `role="switch"` and `accessibilityState={{ checked }}`. iOS gets the switch trait.

Docs: [role](https://reactnative.dev/docs/accessibility#role), [accessibilityState](https://reactnative.dev/docs/accessibility#accessibilitystate)

### Flutter

#### Flutter

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set toggled.** Pass `toggled:` to `Semantics`; both platforms read it as a switch.

Docs: [SemanticsProperties.toggled](https://api.flutter.dev/flutter/semantics/SemanticsProperties/toggled.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## Why

The web says "Notifications on switch" and "off" on toggle. SwiftUI's `Toggle`, `UISwitch`, Compose's switch role and the Views `Switch` all said "switch" with the state, and the Compose switch announced "Off" at once on toggle, where its checkbox role did not. A custom UIKit view cannot get the switch wording; it gets the toggle button trait.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Exact | Exact | Exact | Exact | Exact | **Partial** |

## Screen reader output

Verbatim from the saved runs, section 26 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 26. switch
Notifications on switch
end of 26. switch region
[activation run on "Notifications"]
[focused] Notifications on switch
[activated] off Notifications switch
[moved away and back] Notifications off switch
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
26. switch, Heading
Notifications, Switch button, on, Double-tap to toggle setting.
Notifications (UlKit), Switch button, on, Double-tap to toggle setting.
[activation run on "Notifications"]
[focused] Notifications, Switch button, on, Double-tap to toggle setting.
[activated] Notifications, Switch button, on,, Double-tap to toggle setting.
[moved away and back] Notifications, Switch button, on, , Double-tap to toggle setting.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
26. switch. Heading
(hint) Double-tap to toggle.
On. Notifications. Switch
(hint) Double-tap to toggle.
ON. Notifications (Views). Switch
[activation run on "Notifications"]
[focused] On. Notifications. Switch
[activated] Off=5
[moved away] 23. link. Heading
[back] (hint) Double-tap to toggle.
Off. Notifications. Switch
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Notifications (UIKit), Switch button, on, Double-tap to toggle setting." for a `UISwitch`
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Notifications (UIKit), Switch button, on, Double-tap to toggle setting."
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, by ear with the Caption Panel, rebuilt probe: after a double tap on the `UISwitch` "Off", then "On"
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ON, Notifications (Views), switch" for a `Switch` widget
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "On, Notifications, switch" for `toggleable(role = Switch)`; a click was followed at once by "Off"; on return "Off, Notifications, switch"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Notifications on switch"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Notifications on switch"; after activation "off Notifications switch" at once

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [Roles](../roles.md)
