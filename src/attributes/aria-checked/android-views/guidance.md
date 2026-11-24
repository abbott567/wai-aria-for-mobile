---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-checked` on the web.

Use the `CheckBox` element. Android's own checkbox has no indeterminate state, so for "Select all" use Material's `MaterialCheckBox` instead.

## Checked or unchecked

TalkBack announces "Ticked, Agree to terms, tickbox, double tap to toggle". After a double tap it announces "Not ticked", and after another, "Ticked".

{{ do }}

## Indeterminate

TalkBack announces "Partially ticked, Select all, tickbox, double tap to toggle". After a double tap it announces "Select all, ticked", and after another, "Not ticked".

`MaterialCheckBox` needs a Material theme. The test app does not use one, so this checkbox is given one of its own, with `ContextThemeWrapper(context, R.style.Theme_Material3_Light)`.

{{ do }}

## Not set

TalkBack announces "Read the terms, button, double tap to activate", with nothing about being checked.

Leave the state unset only when the element has no visible checked or unchecked state, as with a plain button. If it shows a checkmark, it needs a state. See "Don't: leave the state off".

{{ do }}

## Don't: leave the state off

Do not render a checkmark on a clickable row without giving its state. When tested in November 2026, TalkBack announced only "Remember me, double tap to activate", and nothing when the checkmark changed.

{{ dont }}

## Docs

- [Android Views: CheckBox](https://developer.android.com/reference/android/widget/CheckBox)
- [Android Views: MaterialCheckBox](https://developer.android.com/reference/com/google/android/material/checkbox/MaterialCheckBox)
