---
rating: Workaround
---
There is an API for connecting a single label, but not for connecting more than one. You can use `LabeledContent` for a single label and it will name the field from it, as `aria-labelledby` does, but a name made up of several text elements has to be written into the field by hand.

Where there is one label, put the field inside `LabeledContent`. VoiceOver names the field from the label, and announces the two as a single element. This is slightly different, as using `aria-labelledby` on the web will still keep them as separate nodes in the accessibility tree.

When combining more than one text element, set the field's `accessibilityLabel` to the whole name.

## Named by one text element

VoiceOver announces "Postcode, text field, double tap to edit". The label is not a separate stop.

{{ do }}

## Named by two text elements

`LabeledContent` takes one label, so the name is written into the field. Keep the name in sync with the visible text if it can change.

VoiceOver announces each element separately, as three separate stops:

1. "Amount"
2. "Amount in pounds, text field, double tap to edit"
3. "In pounds"

{{ do }}

## Don't: pair the label with the field

Do not rely on `.accessibilityLabeledPair(role:id:in:)` to name the field. When tested in November 2026, VoiceOver announced "Postcode" for the label, then "Text field, double tap to edit" for the field, with no name.

{{ dont }}

## Don't: put the second text inside LabeledContent

Do not put anything beside the field inside `LabeledContent`, such as the second text. The field will then not be named at all. When tested in November 2026, VoiceOver announced "Text field, double tap to edit" for the field, meaning the text did not label the field as expected.

{{ dont }}

## Docs

- [SwiftUI: LabeledContent](https://developer.apple.com/documentation/swiftui/labeledcontent)
- [SwiftUI: TextField](https://developer.apple.com/documentation/swiftui/textfield)
- [SwiftUI: accessibilityLabel](https://developer.apple.com/documentation/swiftui/view/accessibilitylabel(_:))
- [SwiftUI: accessibilityLabeledPair](https://developer.apple.com/documentation/swiftui/view/accessibilitylabeledpair(role:id:in:))
