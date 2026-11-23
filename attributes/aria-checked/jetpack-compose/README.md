# `aria-checked` in Jetpack Compose

**On the web:** The checked, unchecked or mixed state of a checkbox-like control, announced on focus and on change.

This page is the Jetpack Compose part of the [`aria-checked` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Jetpack Compose test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-checked` on the web.

Use `Modifier.toggleable` with `Role.Checkbox`, and set a `stateDescription` for every state. For an indeterminate checkbox use `Modifier.triStateToggleable`.

## Checked or unchecked

TalkBack announces "Ticked, Agree to terms, tickbox, double tap to toggle". After a double tap it announces "Not ticked", and after another, "Ticked".

Do:
```kotlin
Row(
    Modifier
        .toggleable(value = agreed, role = Role.Checkbox, onValueChange = { agreed = it })
        .semantics { stateDescription = if (agreed) "ticked" else "not ticked" }
) {
    Checkbox(checked = agreed, onCheckedChange = null)
    Text("Agree to terms")
}
```

## Indeterminate

`selectAll` starts as `ToggleableState.Indeterminate`. TalkBack announces "Partially ticked, Select all, tickbox, double tap to toggle". After a double tap it announces "Select all, ticked", and after another, "Not ticked".

Do:
```kotlin
Row(
    Modifier
        .triStateToggleable(
            state = selectAll,
            role = Role.Checkbox,
            onClick = { selectAll = if (selectAll == ToggleableState.On) ToggleableState.Off else ToggleableState.On }
        )
        .semantics {
            stateDescription = when (selectAll) {
                ToggleableState.On -> "ticked"
                ToggleableState.Off -> "not ticked"
                else -> "partially ticked"
            }
        }
) {
    TriStateCheckbox(state = selectAll, onClick = null)
    Text("Select all")
}
```

## Not set

TalkBack announces "Read the terms, button, double tap to activate", with nothing about being checked.

Leave the state unset only when the element has no visible checked or unchecked state, as with a plain button. If it shows a checkmark, it needs a state. See "Don't: leave the state off".

Do:
```kotlin
Button(onClick = { }) {
    Text("Read the terms")
}
```

## Don't: leave the state off

Do not make a checkbox only clickable. When tested in November 2026, TalkBack announced only "Remember me, double tap to activate", and nothing when the checkmark changed.

Don't:
```kotlin
Row(Modifier.clickable { rememberMe = !rememberMe }) {
    Checkbox(checked = rememberMe, onCheckedChange = null)
    Text("Remember me")
}
```

## Docs

- [Jetpack Compose: toggleable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/selection/package-summary)
- [Jetpack Compose: Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)
- [Jetpack Compose: stateDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Android, Jetpack Compose, TalkBack | [results/jetpack-compose.md](results/jetpack-compose.md) | 23 Nov 2026 |

Back to [`aria-checked`](../README.md).
