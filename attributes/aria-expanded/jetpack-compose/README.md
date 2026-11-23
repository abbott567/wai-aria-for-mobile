# `aria-expanded` in Jetpack Compose

**On the web:** A control which shows and hides additional content announces whether it is expanded or collapsed. It announces when targeted and on a state change.

This page is the Jetpack Compose part of the [`aria-expanded` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Jetpack Compose test app. What a screen reader announces is quoted from the [test results](#test-results).

**Similar**: Compose has no expanded state. A button that offers the expand or collapse action is announced as collapsed or expanded when it is reached, but nothing is announced at the moment it changes.

In the button's `semantics`, give it the `expand` action while it is collapsed, and the `collapse` action while it is expanded. This is Compose 1.8.3, the version in the test app.

## Collapsed or expanded

TalkBack announces "Collapsed, delivery options, button, double tap to activate, actions available use tap with three fingers to view". After a double tap it announces nothing. The new state is heard only when focus comes back to it: "Expanded, delivery options, button, double tap to activate, actions available use tap with three fingers to view". The text it shows, "Standard delivery takes 3 to 5 working days", is reached next to it.

Do:
```kotlin
var delivery by remember { mutableStateOf(false) }

Button(
    onClick = { delivery = !delivery },
    modifier = Modifier.semantics {
        if (delivery) collapse { delivery = false; true } else expand { delivery = true; true }
    },
) {
    Icon(if (delivery) Icons.Filled.KeyboardArrowDown else Icons.AutoMirrored.Filled.KeyboardArrowRight, contentDescription = null)
    Text("Delivery options")
}
if (delivery) Text("Standard delivery takes 3 to 5 working days.")
```

## Not set

TalkBack announces "Contact us, button, double tap to activate", with nothing about being expanded or collapsed. A double tap announces nothing.

Leave the state unset only when the button does not show or hide anything. If it does, it needs a state. See "Don't: leave the state off".

Do:
```kotlin
Button(onClick = {}) { Text("Contact us") }
```

## Don't: leave the state off

Do not show or hide content without giving the button the expand and collapse actions. When tested in November 2026, TalkBack announced only "Returns policy, button, double tap to activate", and a double tap announced nothing, whether the text was shown or hidden. The user is never told that there is more to read.

Don't:
```kotlin
Button(onClick = { returns = !returns }) {
    Icon(if (returns) Icons.Filled.KeyboardArrowDown else Icons.AutoMirrored.Filled.KeyboardArrowRight, contentDescription = null)
    Text("Returns policy")
}
if (returns) Text("You can return an item within 30 days.")
```

## Docs

- [Jetpack Compose: expand and collapse](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)
- [Jetpack Compose: SemanticsActions](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/SemanticsActions)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Android, Jetpack Compose, TalkBack | [results/jetpack-compose.md](results/jetpack-compose.md) | 23 Nov 2026 |

Back to [`aria-expanded`](../README.md).
