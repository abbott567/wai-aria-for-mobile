# `radio` / `radiogroup`

**On the web:** One choice from a set, inside a named group.

A web screen reader said: "Standard selected radio button, 1 of 2, in the Delivery speed group"

**In short:** Radio buttons and their group. Exact on Android; buttons with selection on iOS.

## What to ask for

### iOS

- **UIKit: Only by a workaround.** Use buttons with the `.selected` trait on the chosen one, inside a container with `accessibilityContainerType = .semanticGroup` and a label for the group name. API: none; `.button` + `.selected` trait, group via `accessibilityContainerType` or a label prefix.
- **SwiftUI: Only by a workaround.** Buttons with `.isSelected` on the chosen one, inside `.accessibilityElement(children: .contain)` with a label; VoiceOver speaks the group name on entry. API: `Picker` with `.pickerStyle(.radioGroup)` on macOS only; `.isSelected` trait on iOS.

What the user hears with VoiceOver: "Delivery speed, selected, Standard, Button"

### Android

- **Android Views: Yes, and it sounds the same.** Use `RadioGroup` and `RadioButton`, or the `RadioButton` class name with checked state on custom nodes. API: `className = RadioButton::class.java.name` + `isChecked`; `RadioGroup` widget for the group.
- **Jetpack Compose: Yes, and it sounds the same.** Use `selectable(role = Role.RadioButton)` on each item inside `selectableGroup()`. API: `Modifier.selectable(role = Role.RadioButton)`; `Modifier.selectableGroup()` on the parent.

What the user hears with TalkBack: "Selected, Standard, radio button, 1 of 2"

### React Native

- **React Native: Yes, with a difference.** Use `role="radio"` with `accessibilityState={{ checked }}` and `role="radiogroup"` on the container; iOS speaks the roles as value text. API: `role="radio"` / `accessibilityRole="radio"` + `accessibilityState={{ checked }}`; `role="radiogroup"` / `accessibilityRole="radiogroup"`; both spoken as value text on iOS.

### Flutter

- **Flutter: Yes, with a difference.** Set `checked:` and `inMutuallyExclusiveGroup: true` on each item and `SemanticsRole.radioGroup` on the container; Android gets real radio buttons, iOS buttons with selection. API: `Semantics(checked:, inMutuallyExclusiveGroup: true)`; Android `RadioButton` class, `SemanticsRole.radioGroup` becomes `RadioGroup`; iOS button + selected, no group.

## Why

The web says "Standard selected radio button, 1 of 2" inside a named group. Android matched it in both Views and Compose, with the group giving "1 of 2". iOS has no radio role or group: the probe's buttons read "Delivery speed, selected, Standard, Button", the container's label spoken once on entry, which is the best iOS can do.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Exact | Exact | Partial | Partial | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 25 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 25. radio and radiogroup
Delivery speed group
Delivery speed
Standard selected radio button, 1 of 2
 Standard
Express radio button, 2 of 2
 Express
end of Delivery speed group
end of 25. radio and radiogroup region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
radiogroup, Heading 25. radio slash
No radio role; is Selected on the chosen one, group by contain plus label
Delivery speed, selected, Standard, Button
A11y Probe, Delivery speed, Express, Button
, Charge port to the right
Notifications (UlKit), Switch button, on, Double-tap to toggle setting.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
25. radio / radiogroup. Heading
Selected. Standard. Radio button. 1 of 2. In list. 2 items
(hint) Double-tap to toggle.
Not selected. Express. Radio button. 2 of 2
(hint) Double-tap to toggle.
selected. Standard (Views). Radio button. Out of list
(hint) Double-tap to toggle.
not selected. Express (Views). Radio button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery speed, selected, Standard, Button" on entering the `.contain` group, then "Express, Button"; the group name is spoken once on entry
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "selected, Standard (Views), radio button" and "not selected, Express (Views), radio button" for a `RadioGroup`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Selected, Standard, radio button, 1 of 2, in list, 2 items" and "Not selected, Express, radio button, 2 of 2" for `selectable(role = RadioButton)` in a `selectableGroup()`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Delivery speed group", "Standard selected radio button, 1 of 2", "Express radio button, 2 of 2", "end of Delivery speed group"

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [Roles](../roles.md)
