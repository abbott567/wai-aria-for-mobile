# `aria-hidden` in Jetpack Compose

**On the web:** Removes an element, and all of its children from the accessibility tree, so nothing is announced.

This page is the Jetpack Compose part of the [`aria-hidden` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Jetpack Compose test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web. It takes two modifiers: `hideFromAccessibility()` hides one element, and an empty `clearAndSetSemantics { }` hides a group and everything inside it.

Add `Modifier.semantics { hideFromAccessibility() }` to the element. This replaced the older `invisibleToUser()`. There is no setting for "not hidden", leaving the modifier off is the only way to expose it.

## Hidden image

TalkBack announces "Featured item". Touching the star announces nothing.

Do:
```kotlin
Icon(
    Icons.Filled.Star,
    contentDescription = "Star",
    modifier = Modifier.semantics { hideFromAccessibility() }
)
```

## Hidden text

TalkBack announces "Featured item". Touching "New" announces nothing.

Do:
```kotlin
Text("New", Modifier.semantics { hideFromAccessibility() })
```

## Hidden with everything inside it

`hideFromAccessibility()` hides only the element it is on, so for a group, use an empty `clearAndSetSemantics { }`. It wipes everything inside the group.

TalkBack announces "Featured item". Touching the star or "New" announces nothing.

Do:
```kotlin
Row(Modifier.clearAndSetSemantics { }) {
    Icon(Icons.Filled.Star, contentDescription = "Star")
    Text(" New")
}
```

## Set to not hidden and Not set

Both are the same code. TalkBack announces "Star, image", then "Featured item". Touching the star announces "Star, image".

Do:
```kotlin
Icon(Icons.Filled.Star, contentDescription = "Star")
```

## Not set, with no name

A star with no name and nothing set. TalkBack announces only "Featured item", and touching the star announces nothing, so a decorative icon with no description needs nothing doing to it.

Compose asks for a description on every icon. `null` gives it none.

Do:
```kotlin
Icon(Icons.Filled.Star, contentDescription = null)
```

## Don't: hide a control

Do not hide a control. In Compose it is only partly hidden, because `hideFromAccessibility()` does not hide the text inside the button. When tested in November 2026, swiping skipped the "Save" button, but touching it announced "Save", with no sign that it is a button.

Don't:
```kotlin
Button(
    onClick = { },
    modifier = Modifier.semantics { hideFromAccessibility() }
) {
    Text("Save")
}
```

## Don't: hide a group with hideFromAccessibility

Do not rely on `hideFromAccessibility()` to hide what is inside an element. It hides that element only. When tested in November 2026, TalkBack announced "Star, image", then "New", then "Featured item", and touching the star or "New" announced them too.

Don't:
```kotlin
Row(Modifier.semantics { hideFromAccessibility() }) {
    Icon(Icons.Filled.Star, contentDescription = "Star")
    Text(" New")
}
```

## Docs

- [Jetpack Compose: semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)
- [Jetpack Compose: clearAndSetSemantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Android, Jetpack Compose, TalkBack | [results/jetpack-compose.md](results/jetpack-compose.md) | 23 Nov 2026 |

Back to [`aria-hidden`](../README.md).
