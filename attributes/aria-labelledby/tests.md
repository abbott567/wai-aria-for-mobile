# Tests for `aria-labelledby`

Do each test and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both sets, so every result can be compared like for like.

## Mobile

1. Swipe right through everything that makes up each element
2. Double tap the "Postcode" field and wait for the keyboard
3. Swipe away and come back to the "Postcode" field
4. Double tap the "Postcode" label and wait three seconds
5. Double tap the "Amount" field and wait for the keyboard
6. Swipe away and come back to the "Amount" field

## Web

1. Move right through everything that makes up each element
2. Not applicable: there is no on-screen keyboard to wait for, and the field takes typing as soon as it has focus
3. Move away and come back to the "Postcode" field
4. Press the space bar or Enter on the "Postcode" label and wait three seconds
5. Not applicable: there is no on-screen keyboard to wait for, and the field takes typing as soon as it has focus
6. Move away and come back to the "Amount" field

## Notes

Every app has the same two examples:

1. Named by one text element: A text field with the visible text "Postcode" beside it. It should announce its name as "Postcode".
2. Named by two text elements: A text field with the visible text "Amount" before it and "in pounds" after it. It should announce its name as "Amount in pounds".

In test 1, listen for whether each field announces its whole name, and whether the visible text is also announced on its own.

Test 4 is for the apps where "Postcode" is a stop of its own. The Jetpack Compose app has no separate label.

The SwiftUI app has a third example, under a caption that starts "Don't". It is a mistake shown on purpose, so that what goes wrong can be heard. In tests 1 to 4, write down what it announces as well.

On the Mac, tests 2 and 5 do not apply.

## Logging the results

Log one file for each platform in [aria-labelledby/results/](results/). To see a full example of a test file, see the [README](../../README.md#how-a-result-is-written-down).

Log:

1. The technical information in the frontmatter

2. Each test as a heading

3. What was announced, word-for-word
