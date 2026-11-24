---
rating: Similar
---
It can be done, but on iOS VoiceOver announces a switch button that is on or off, never a checkbox. The indeterminate state is lost there: it is announced as "off", so an indeterminate checkbox tells the user it is not checked at all.

Wrap the control in `Semantics` with `checked:` and `enabled: true`, and `mixed: true` for an indeterminate checkbox.

## Checked or unchecked

VoiceOver announces "Agree to terms, switch button on, double tap to toggle setting". After a double tap it announces "Off", and after another, "On".

TalkBack announces "Ticked, Agree to terms, tickbox, double tap to toggle". After a double tap it announces "Not ticked", and after another, "Ticked".

{{ do }}

## Indeterminate

`selectAll` starts as `null`, which stands for indeterminate. VoiceOver announces "Select all, switch button off, double tap to toggle setting". It says "off" where it should say the checkbox is indeterminate. After a double tap it announces "On", and after another, "Off".

TalkBack announces "Partially ticked, Select all, tickbox, double tap to toggle". After a double tap it announces "Select all, ticked", and after another, "Not ticked".

{{ do }}

## Not set

VoiceOver announces "Read the terms, button", with nothing about being checked. A double tap announces "Read the terms". TalkBack announces "Read the terms, button, double tap to activate".

Leave the state unset only when the element has no visible checked or unchecked state, as with a plain button. If it shows a checkmark, it needs a state. See "Don't: leave the state off".

{{ do }}

## Don't: leave the state off

Do not render a checkmark without giving its state. When tested in November 2026, VoiceOver announced only "Remember me", and TalkBack "Remember me, double tap to activate", and neither said anything when the checkmark changed.

{{ dont }}

## Docs

- [Flutter: Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)
- [Flutter: SemanticsProperties.checked](https://api.flutter.dev/flutter/semantics/SemanticsProperties/checked.html)
- [Flutter: SemanticsProperties.mixed](https://api.flutter.dev/flutter/semantics/SemanticsProperties/mixed.html)
- [Flutter: SemanticsProperties.enabled](https://api.flutter.dev/flutter/semantics/SemanticsProperties/enabled.html)
