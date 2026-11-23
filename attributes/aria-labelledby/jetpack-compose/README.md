# `aria-labelledby` in Jetpack Compose

**On the web:** Names an element from the text of one or more other elements, such as a visible label beside a field.

This page is the Jetpack Compose part of the [`aria-labelledby` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Jetpack Compose test app. What a screen reader announces is quoted from the [test results](#test-results).

**Workaround**: There is no API to link one element to another. Put the label in the field itself instead.

Pass the visible label text as the field's own `label`. The label then becomes part of the field, not a separate element.

## Named by one text element

TalkBack announces "Edit box, Postcode, double tap to edit text", followed by its usual hints. There is one stop: the label is not announced on its own.

Do:
```kotlin
TextField(
    value = postcode,
    onValueChange = { postcode = it },
    label = { Text("Postcode") }
)
```

## Named by two text elements

The suffix is supplied using the `suffix` arg. However, a Material text field with a label shows its suffix only once it is being edited or it has text in it, which could be a usability issue as the suffix is only announced as part of the name whilst it is visible. It is not announced by TalkBack when the field is empty and not being edited.

Before the field is edited, TalkBack announces "Edit box, Amount, double tap to edit text", followed by its usual hints. While it is being edited, TalkBack announces "Editing, edit box, amount in pounds".

Do:
```kotlin
TextField(
    value = amount,
    onValueChange = { amount = it },
    label = { Text("Amount") },
    suffix = { Text("in pounds") }
)
```

## Docs

- [Jetpack Compose: TextField](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Android, Jetpack Compose, TalkBack | [results/jetpack-compose.md](results/jetpack-compose.md) | 23 Nov 2026 |

Back to [`aria-labelledby`](../README.md).
