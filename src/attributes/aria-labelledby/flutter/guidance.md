---
rating: Workaround
---
There is no API to link one element to another. Put the label in the field itself instead.

Wrap the field in `Semantics(label: ...)` with the visible label's text.

## Named by one text element

VoiceOver announces "Postcode" for the label, then "Postcode, text field, double tap to edit" for the field. TalkBack announces "Postcode", then "Edit box, Postcode, double tap to edit text", followed by its usual hints.

{{ do }}

## Named by two text elements

VoiceOver announces "Amount", then "Amount in pounds, text field, double tap to edit", then "In pounds". TalkBack announces "Amount", then "Edit box, Amount in pounds, double tap to edit text" for the field, followed by its usual hints, then "In pounds".

{{ do }}

## Docs

- [Flutter: Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)
- [Flutter: SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)
