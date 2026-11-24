---
web: Names an element from the text of one or more other elements, such as a visible label beside a field.
finished: 2026-11-23
order: 2
source: input-label
---
## Why

A field or control often has visible text nearby which could act as its name. Assigning the visible text as the name means a screen reader announces it when focusing the element. So, the label people see and the name people hear are the same, and they stay in sync if the visible text changes.

## On mobile

Android Views has a real link between a label and a field, and from Android 16 it can link a field to more than one label. React Native has a link on Android for a single label. In SwiftUI, `LabeledContent` names a field from one label, but not from two. Everywhere else the name has to be written into the field itself.

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-labelledby).

| Value | What it means |
| --- | --- |
| A list of one or more ids | The elements whose text names this element. There is no default and no fixed list of values |

The specification adds two things.

1. Where no visible label is possible, authors should use `aria-label` instead.

2. Where an element has both, `aria-labelledby` wins.

## Test examples

The value is a list of one or more ids, so every test app has the following two examples:

1. **Named by one text element** (`aria-labelledby="postcode-label"`): A text field with the visible text "Postcode" beside it, which should announce its name as "Postcode".

2. **Named by two text elements** (`aria-labelledby="amount-label amount-unit"`): A text field with the visible text "Amount" before it and "in pounds" after it, which should announce its name as "Amount in pounds".

The SwiftUI app also shows two mistakes, and the Android Views app one, each under a caption that starts "Don't", so that what goes wrong can be heard.
