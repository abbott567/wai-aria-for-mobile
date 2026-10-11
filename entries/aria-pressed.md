# `aria-pressed`

A toggle button. Every platform folds it into checked or switch machinery.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | Partial | **Partial** |

## What the tests show

The web says "Bold selected toggle button". iOS says "Bold, Switch button, On"; Compose's icon toggle is "ticked, capital B, tick box" and goes silent when off; the Views `ToggleButton` is "Bold on, switch". Nothing native says pressed, so the user hears a checkbox or a switch where the web has a toggle button.

## Screen reader output

Verbatim from the saved runs, section 8 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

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

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
8. aria-pressed, Heading.
Off (iOS 17) is Toggle trait plus value On slash
Bold, Switch button, On, Double-tap to toggle setting.
[activation run on "Bold"]
[focused] Bold, Switch button, On, Double-tap to toggle setting.
[activated] Bold, Switch button, On,, Double-tap to toggle setting.
[moved away and back] Bold, Switch button, On,, Double-tap to toggle setting.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
8. aria-pressed. Heading
Compose: toggleable(role = Checkbox), as IconToggleButton does. Views: isChecked on a checkable node
(hint) Double-tap to toggle.
ticked. capital B. Tick box
(hint) Double-tap to toggle.
Bold on. Switch
[activation run on "B"]
[focused] ticked. capital B. Tick box
[moved away] (hint) Double-tap to toggle.
ticked. Agree to terms (Views, custom checkable)
[back] (hint) Double-tap to toggle.
capital B. Tick box
```

## UIKit

**Rating: Partial.** Use the `.toggleButton` trait (iOS 17) with a value of "On" or "Off". Before iOS 17, the `.selected` trait.

API: `.toggleButton` trait + value `"On"` / `"Off"` (iOS 17+); before that, `.selected` (state)

## SwiftUI

**Rating: Partial.** Add `.isToggle` and bind the value to "On" or "Off".

API: `.isToggle` trait + value (iOS 17+) (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Bold, Switch button, On, Double-tap to toggle setting." for `.isToggle` + value

## Android Views

**Rating: Partial.** Use `ToggleButton`, or `isChecked` on a checkable node; TalkBack calls it a switch.

API: `isChecked` on a checkable node, or `stateDescription` (state / value)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Bold on, switch" for a `ToggleButton` widget

## Jetpack Compose

**Rating: Partial.** Use `toggleable(role = Role.Switch)` rather than the checkbox role, since the switch role announces its change and the checkbox role does not.

API: `Modifier.toggleable(role = Role.Checkbox)`, which is what Material 3's `IconToggleButton` uses (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ticked, capital B, tick box" for Material 3's `FilledIconToggleButton`; a click said nothing, and on return the state was gone: "capital B, tick box"

## React Native

**Rating: Partial.** Use `accessibilityRole="togglebutton"` with `accessibilityState={{ checked }}`.

API: `accessibilityRole="togglebutton"` + `accessibilityState={{ checked }}` (state)

## Flutter

**Rating: Partial.** Set `toggled:`; Android makes it a switch and iOS uses a native switch proxy, which is the clearest of the options.

API: `Semantics(toggled:)`; Android `Switch` class; iOS a hidden native `UISwitch` proxy (state)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Bold selected toggle button"
- Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Bold selected toggle button"; after activation "Bold toggle button"

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
