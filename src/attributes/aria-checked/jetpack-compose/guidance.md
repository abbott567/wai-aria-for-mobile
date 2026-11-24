---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-checked` on the web.

Use `Modifier.toggleable` with `Role.Checkbox`, and set a `stateDescription` for every state. For an indeterminate checkbox use `Modifier.triStateToggleable`.

## Checked or unchecked

TalkBack announces "Ticked, Agree to terms, tickbox, double tap to toggle". After a double tap it announces "Not ticked", and after another, "Ticked".

{{ do }}

## Indeterminate

`selectAll` starts as `ToggleableState.Indeterminate`. TalkBack announces "Partially ticked, Select all, tickbox, double tap to toggle". After a double tap it announces "Select all, ticked", and after another, "Not ticked".

{{ do }}

## Not set

TalkBack announces "Read the terms, button, double tap to activate", with nothing about being checked.

Leave the state unset only when the element has no visible checked or unchecked state, as with a plain button. If it shows a checkmark, it needs a state. See "Don't: leave the state off".

{{ do }}

## Don't: leave the state off

Do not make a checkbox only clickable. When tested in November 2026, TalkBack announced only "Remember me, double tap to activate", and nothing when the checkmark changed.

{{ dont }}

## Docs

- [Jetpack Compose: toggleable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/selection/package-summary)
- [Jetpack Compose: Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)
- [Jetpack Compose: stateDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)
