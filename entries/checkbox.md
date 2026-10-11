# `checkbox`

A checkbox. Exact in Android Views; a switch on iOS; silent when unchecked in Compose.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Exact | Partial | Partial | Weak | **Weak** |

## What the tests show

The web says "ticked tickbox" and "unticked" on toggle. The Android `CheckBox` matched it. iOS has no checkbox role: `Toggle` and the toggle trait are both spoken as "switch button" with "on" or "checked". Compose's checkbox role is the weak one: "ticked" when checked, nothing when unchecked, a beep on toggle.

## Screen reader output

Verbatim from the saved runs, section 24 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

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

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
24. checkbox, Heading
No checkbox role; Toggle, then is Toggle trait
A11y probe, Heading.
Send me updates (Toggle), Switch button, on, Double-tap to toggle setting.
Send me updates, Switch button, checked, Double-tap to toggle setting.
[activation run on "Send me updates"]
[focused] Send me updates (Toggle), Switch button, on, Double-tap to toggle setting.
[activated] Send me updates (Toggle), Switch button, on,, Double-tap to toggle setting.
[moved away and back] Send me updates (Toggle), Switch button, on,, Double-tap to toggle setting.
[activation run on "Send me updates (Toggle)"]
[focused] Send me updates (Toggle), Switch button, on, Double-tap to toggle setting.
[activated] Send me updates (Toggle), Switch button, on,, Double-tap to toggle setting.
[moved away and back] Send me updates (Toggle), Switch button, on,, Double-tap to toggle setting.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
24. checkbox. Heading
(hint) Double-tap to toggle.
ticked. Send me updates. Tick box
(hint) Double-tap to toggle.
ticked. Send me updates (Views). Tick box
[activation run on "Send me updates"]
[focused] ticked. Send me updates. Tick box. Out of list
[moved away] Apples. 1 of 3. In list. 3 items
[back] (hint) Double-tap to toggle.
Send me updates. Tick box. Out of list
[activation run on "Send me updates (Views)"]
[focused] ticked. Send me updates (Views). Tick box
[activated] not ticked
not ticked=5
[moved away] Apples. 1 of 3. In list. 3 items
[back] (hint) Double-tap to toggle.
not ticked. Send me updates (Views). Tick box. Out of list
```

## UIKit

**Rating: Partial.** Use the `.toggleButton` trait (iOS 17) with a value of "checked" or "unchecked". VoiceOver will call it a switch button.

API: none as a trait; `.toggleButton` + value (iOS 17+), or `.button` + value `"checked"` (state / value)

## SwiftUI

**Rating: Partial.** Use `Toggle` for a real control, or `.isToggle` plus a value on a custom one. Neither sounds like a checkbox.

API: `Toggle` with `.checkboxStyle` on macOS only; `.isToggle` trait + value on iOS (state / value)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Send me updates (Toggle), Switch button, on, Double-tap to toggle setting." for `Toggle`; "Send me updates, Switch button, checked, Double-tap to toggle setting." for `.isToggle` + value

## Android Views

**Rating: Exact.** Use the `CheckBox` widget, or give a custom node the `CheckBox` class name.

API: `className = CheckBox::class.java.name` + `isCheckable` + `isChecked` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ticked, Send me updates (Views), tick box" for a `CheckBox` widget; a click was followed at once by "not ticked"; on return "not ticked, Send me updates (Views), tick box"

## Jetpack Compose

**Rating: Partial.** Use `toggleable(role = Role.Checkbox)`, and add a `stateDescription` for the unchecked state, since TalkBack 17 is silent for it. Or embed a Views `CheckBox` where the state matters.

API: `Modifier.toggleable(role = Role.Checkbox)`; on TalkBack 17 the unchecked state is silent and a toggle gives only a beep, where the Views `CheckBox` says "not ticked" (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ticked, Send me updates, tick box" for `toggleable(role = Checkbox)`; a click said nothing; on return "Send me updates, tick box" with no state

## React Native

**Rating: Partial.** Use `role="checkbox"` with `accessibilityState={{ checked }}`; iOS speaks "checkbox" as value text.

API: `role="checkbox"` / `accessibilityRole="checkbox"` + `accessibilityState={{ checked }}`; no iOS trait, RN speaks "checkbox" as value text (state / value)

## Flutter

**Rating: Weak.** Set `checked:`; Android makes a `CheckBox`. On iOS supply a `value:` as well, since the bridge's "1" and "0" are read literally.

API: `Semantics(checked:)`; Android `CheckBox` class; iOS button trait + value "1" / "0", which VoiceOver reads literally, no checkbox role (state / value)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Send me updates ticked tickbox"
- Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Send me updates ticked tickbox"; after activation "unticked Send me updates tickbox" at once

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [Roles](../roles.md)
