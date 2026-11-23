# `aria-label` in Jetpack Compose

**On the web:** Gives an element an accessible name that replaces its content. The name is announced by screen readers and used for "say what you see" features when using voice recognition.

This page is the Jetpack Compose part of the [`aria-label` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Jetpack Compose test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web. It takes more care than the other frameworks, because the two examples need two different calls.

## An icon with no text

If the control is an `Icon` or `Image`, pass `contentDescription = "Search"` to it and leave no text child. There is nothing to clear, so TalkBack reads only the description and the role.

TalkBack announces "Search, button, double tap to activate".

Do:
```kotlin
IconButton(onClick = { }) {
    Icon(Icons.Default.Search, contentDescription = "Search")
}
```

## Visible text replaced

Put `Modifier.clearAndSetSemantics { contentDescription = "Close" }` on the text inside the button. It clears the text's own name and sets the new one, so that TalkBack announces only the new name and the button's role.

TalkBack announces "Close, button, double tap to activate". The "X" is not read.

Do:
```kotlin
IconButton(onClick = { }) {
    Text("X", Modifier.clearAndSetSemantics { contentDescription = "Close" })
}
```

Do not add the modifier to the button itself, because it also clears the button's role and its tap action. TalkBack then stops announcing "double tap to activate". Heard on 20 November 2026, on a "Search" button built this way: TalkBack announced "Search, button" and nothing more.

Don't:
```kotlin
IconButton(
    onClick = { },
    modifier = Modifier.clearAndSetSemantics { contentDescription = "Close"; role = Role.Button }
) {
    Text("X")
}
```

Also, avoid setting `contentDescription` through the ordinary `semantics` modifier on a button with text inside it. It adds the description to the text rather than replacing it, so both are read. Heard on 22 November 2026: TalkBack announced "Close, capital x, button, double tap to activate".

Don't:
```kotlin
IconButton(
    onClick = { },
    modifier = Modifier.semantics { contentDescription = "Close" }
) {
    Text("X")
}
```

## Docs

- [Jetpack Compose: Icon](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)
- [Jetpack Compose: Image](https://developer.android.com/reference/kotlin/androidx/compose/foundation/package-summary)
- [Jetpack Compose: contentDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)
- [Jetpack Compose: clearAndSetSemantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Android, Jetpack Compose, TalkBack | [results/jetpack-compose.md](results/jetpack-compose.md) | 22 Nov 2026 |

Back to [`aria-label`](../README.md).
