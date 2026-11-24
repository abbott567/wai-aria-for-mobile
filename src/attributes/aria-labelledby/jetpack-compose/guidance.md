---
rating: Workaround
---
There is no API to link one element to another. Put the label in the field itself instead.

Pass the visible label text as the field's own `label`. The label then becomes part of the field, not a separate element.

## Named by one text element

TalkBack announces "Edit box, Postcode, double tap to edit text", followed by its usual hints. There is one stop: the label is not announced on its own.

{{ do }}

## Named by two text elements

The suffix is supplied using the `suffix` argument. However, a Material text field with a label shows its suffix only once it is being edited or it has text in it, which could be a usability issue as the suffix is only announced as part of the name while it is visible. It is not announced by TalkBack when the field is empty and not being edited.

Before the field is edited, TalkBack announces "Edit box, Amount, double tap to edit text", followed by its usual hints. While it is being edited, TalkBack announces "Editing, edit box, amount in pounds".

{{ do }}

## Docs

- [Jetpack Compose: TextField](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)
