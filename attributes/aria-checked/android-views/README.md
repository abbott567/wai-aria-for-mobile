# `aria-checked` in Android Views

**On the web:** The checked, unchecked or mixed state of a checkbox-like control, announced on focus and on change.

This page is the Android Views part of the [`aria-checked` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Android Views test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-checked` on the web.

Use the `CheckBox` element. Android's own checkbox has no indeterminate state, so for "Select all" use Material's `MaterialCheckBox` instead.

## Checked or unchecked

TalkBack announces "Ticked, Agree to terms, tickbox, double tap to toggle". After a double tap it announces "Not ticked", and after another, "Ticked".

Do:
```kotlin
CheckBox(context).apply {
    text = "Agree to terms"
    isChecked = true
}
```

## Indeterminate

TalkBack announces "Partially ticked, Select all, tickbox, double tap to toggle". After a double tap it announces "Select all, ticked", and after another, "Not ticked".

`MaterialCheckBox` needs a Material theme. The test app does not use one, so this checkbox is given one of its own, with `ContextThemeWrapper(context, R.style.Theme_Material3_Light)`.

Do:
```kotlin
MaterialCheckBox(context).apply {
    text = "Select all"
    checkedState = MaterialCheckBox.STATE_INDETERMINATE
}
```

## Not set

TalkBack announces "Read the terms, button, double tap to activate", with nothing about being checked.

Leave the state unset only when the element has no visible checked or unchecked state, as with a plain button. If it shows a checkmark, it needs a state. See "Don't: leave the state off".

Do:
```kotlin
Button(context).apply {
    text = "Read the terms"
}
```

## Don't: leave the state off

Do not render a checkmark on a clickable row without giving its state. When tested in November 2026, TalkBack announced only "Remember me, double tap to activate", and nothing when the checkmark changed.

Don't:
```kotlin
val tick = ImageView(context).apply {
    setImageResource(android.R.drawable.checkbox_on_background)
}
LinearLayout(context).apply {
    addView(tick)
    addView(TextView(context).apply { text = "Remember me" })
    setOnClickListener { /* swap the checkmark's image */ }
}
```

## Docs

- [Android Views: CheckBox](https://developer.android.com/reference/android/widget/CheckBox)
- [Android Views: MaterialCheckBox](https://developer.android.com/reference/com/google/android/material/checkbox/MaterialCheckBox)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Android, Android Views, TalkBack | [results/android-views.md](results/android-views.md) | 23 Nov 2026 |

Back to [`aria-checked`](../README.md).
