---
rating: Workaround
---
There is no API that links one element to another. The name has to be written into the field by hand.

Set the field's `accessibilityLabel` to the text of the visible label. Keep the two in sync if the label text can change.

## Named by one text element

VoiceOver announces "Postcode" for the label, then "Postcode, text field, double tap to edit" for the field.

{{ do }}

## Named by two text elements

VoiceOver announces "Amount", then "Amount in pounds, text field, double tap to edit" for the field, then "In pounds".

{{ do }}

## Docs

- [UIKit: accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)
