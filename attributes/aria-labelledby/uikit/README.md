# `aria-labelledby` in UIKit

**On the web:** Names an element from the text of one or more other elements, such as a visible label beside a field.

This page is the UIKit part of the [`aria-labelledby` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the UIKit test app. What a screen reader announces is quoted from the [test results](#test-results).

**Workaround**: There is no API that links one element to another. The name has to be written into the field by hand.

Set the field's `accessibilityLabel` to the text of the visible label. Keep the two in sync if the label text can change.

## Named by one text element

VoiceOver announces "Postcode" for the label, then "Postcode, text field, double tap to edit" for the field.

Do:
```swift
let label = UILabel()
label.text = "Postcode"

let field = UITextField()
field.borderStyle = .roundedRect
field.accessibilityLabel = "Postcode"
```

## Named by two text elements

VoiceOver announces "Amount", then "Amount in pounds, text field, double tap to edit" for the field, then "In pounds".

Do:
```swift
let amount = UITextField()
amount.borderStyle = .roundedRect
amount.accessibilityLabel = "Amount in pounds"
```

## Docs

- [UIKit: accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, UIKit, VoiceOver | [results/uikit.md](results/uikit.md) | 23 Nov 2026 |

Back to [`aria-labelledby`](../README.md).
