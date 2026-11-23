# Tests for `aria-labelledby`

Do each test and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both sets, so every result can be compared like for like.

## Mobile

1. Swipe right through everything that makes up each element
2. Double tap each field and wait for the keyboard
3. Swipe away and come back to each field
4. Double tap each label that can be focused on its own, and wait three seconds

## Web

1. Move right through everything that makes up each element
2. Not applicable: there is no on-screen keyboard to wait for, and a field takes typing as soon as it has focus
3. Move away and come back to each field
4. Press the space bar or Enter on each label that can be focused on its own, and wait three seconds

## Notes

Every app has the same two examples:

1. Named by one text element: A text field with the visible text "Postcode" beside it. It should announce its name as "Postcode".

2. Named by two text elements: A text field with the visible text "Amount" before it and "in pounds" after it. It should announce its name as "Amount in pounds".

The SwiftUI app has two more examples, and the Android Views app one, each under a caption that starts "Don't". They are mistakes shown on purpose, so that what goes wrong can be heard.

Every test covers every example, in the order they are on the screen, with each example under its caption. The "Don't" examples are last on the screen, so they are last in every test.

In test 1, listen for whether each field announces its whole name, and whether the visible text is also announced on its own.

Do tests 2 and 3 on one field before moving on to the next, so that the field is still being edited when you come back to it.

In test 4, a label that is part of its field cannot be focused on its own. Write *Not applicable* for that example. The Jetpack Compose app has no separate labels, and nor does the first example in the SwiftUI app.

On the Mac, test 2 does not apply.

## Logging the results

Log one file for each place tested, in the `results` folder of its framework, such as [flutter/results/](flutter/results/). The Mac's file goes in [web/results/](web/results/). To see a full example of a test file, see [CONTRIBUTING.md](../../CONTRIBUTING.md#how-a-result-is-written-down).

Log:

1. The technical information in the frontmatter

2. Each test as a heading

3. What was announced, word-for-word
