---
rating: Similar
---
It can be done, and both screen readers announce a checkbox. But on Android nothing is announced at the moment it changes, and an indeterminate checkbox still says "mixed" once it is checked.

Give the control `role="checkbox"` and set `aria-checked` to `true`, `false` or `"mixed"`.

## Checked or unchecked

VoiceOver announces "Agree to terms, checkbox, checked". After a double tap it announces "Agree to terms, checkbox, unchecked", and after another, "Agree to terms, checkbox, checked".

TalkBack announces "Ticked, Agree to terms, tickbox, double tap to toggle". After a double tap it announces nothing. The new state is heard only when focus comes back to it: "Not ticked, Agree to terms, tickbox, double tap to toggle".

{{ do }}

## Indeterminate

`selectAll` starts as `"mixed"`. VoiceOver announces "Select all, checkbox, mixed". After a double tap it announces "Select all, checkbox, checked", and after another, "Select all, checkbox, unchecked".

TalkBack announces "Select all, mixed, tickbox, double tap to activate". After a double tap it announces nothing. Coming back to it once it is checked, TalkBack announces "Ticked, Select all, mixed, double tap to toggle": it still says "mixed" when it is no longer indeterminate. React Native on Android adds the word "mixed" to the name of an indeterminate checkbox, and the word stays after the state changes. With `"mixed"`, give the control an `aria-label` as well.

{{ do }}

In an earlier test app, an indeterminate checkbox with no `aria-label` was announced by TalkBack as "mixed, tick box", with no name. That has not been tested in the current app.

## Not set

VoiceOver announces "Read the terms, button", with nothing about being checked. A double tap announces "Read the terms". TalkBack announces "Read the terms, button, double tap to activate".

Leave the state unset only when the element has no visible checked or unchecked state, as with a plain button. If it shows a checkmark, it needs a state. See "Don't: leave the state off".

{{ do }}

## Don't: leave the state off

Do not render a checkmark without giving its state. When tested in November 2026, VoiceOver announced only "Remember me", and TalkBack "Remember me, double tap to activate", even when the checkmark changed.

{{ dont }}

## Docs

- [React Native: aria-checked](https://reactnative.dev/docs/accessibility#aria-checked)
- [React Native: role](https://reactnative.dev/docs/accessibility#role)
- [React Native: aria-label](https://reactnative.dev/docs/accessibility#aria-label)
