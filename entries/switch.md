# `switch`

A switch. Exact everywhere except custom UIKit.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Exact | Exact | Exact | Exact | Exact | **Partial** |

## What the tests show

The web says "Notifications on switch" and "off" on toggle. SwiftUI's `Toggle`, `UISwitch`, Compose's switch role and the Views `Switch` all said "switch" with the state, and the Compose switch announced "Off" at once on toggle, where its checkbox role did not. A custom UIKit view cannot get the switch wording; it gets the toggle button trait.

## Screen reader output

Verbatim from the saved runs, section 26 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 26. switch
Notifications on switch
end of 26. switch region
[activation run on "Notifications"]
[focused] Notifications on switch
[activated] off Notifications switch
[moved away and back] Notifications off switch
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
[activation run on "Notifications"]
[focused] Notifications, Switch button, on, Double-tap to toggle setting.
[activated] Notifications, Switch button, on,, Double-tap to toggle setting.
[moved away and back] Notifications, Switch button, on, , Double-tap to toggle setting.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
26. switch. Heading
(hint) Double-tap to toggle.
On. Notifications. Switch
(hint) Double-tap to toggle.
ON. Notifications (Views). Switch
[activation run on "Notifications"]
[focused] On. Notifications. Switch. Out of list
[activated] Off=5
[moved away] Selected. Standard. Radio button. 1 of 2. In list. 2 items
[back] (hint) Double-tap to toggle.
Off. Notifications. Switch. Out of list
```

## UIKit

**Rating: Partial.** Use `UISwitch`. A custom view can only be a toggle button.

API: `UISwitch` announces "switch button" through a private trait, whose raw value RN hard-codes; custom views have only `.toggleButton` (iOS 17+) (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Notifications (UIKit), Switch button, on, Double-tap to toggle setting." for a `UISwitch`

## SwiftUI

**Rating: Exact.** Use `Toggle`.

API: `Toggle` (state)

## Android Views

**Rating: Exact.** Use the `Switch` widget, or the `Switch` class name on a custom checkable node.

API: `className = Switch::class.java.name` + `isCheckable` + `isChecked` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ON, Notifications (Views), switch" for a `Switch` widget

## Jetpack Compose

**Rating: Exact.** Use `Switch`, or `toggleable(role = Role.Switch)` on a custom row.

API: `Modifier.toggleable(role = Role.Switch)` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "On, Notifications, switch" for `toggleable(role = Switch)`; a click was followed at once by "Off"; on return "Off, Notifications, switch"

## React Native

**Rating: Exact.** Use `role="switch"` with `accessibilityState={{ checked }}`; iOS gets the private switch trait.

API: `role="switch"` / `accessibilityRole="switch"` + `accessibilityState={{ checked }}`; on iOS RN applies the private switch trait (state)

## Flutter

**Rating: Exact.** Set `toggled:`; both platforms announce a switch.

API: `Semantics(toggled:)`; Android `Switch` class; iOS a hidden native `UISwitch` proxy, so VoiceOver says switch (state)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Notifications on switch"
- Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Notifications on switch"; after activation "off Notifications switch" at once

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [Roles](../roles.md)
