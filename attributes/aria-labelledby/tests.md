# Tests for `aria-labelledby`

Do each test and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both sets, so every result can be compared like for like.

## Mobile

1. Swipe right through everything that makes up each element
2. Double tap the "Postcode" field and wait for the keyboard
3. Swipe away and come back to the field
4. Double tap the "Postcode" label and wait three seconds

## Web

1. Move right through everything that makes up each element
2. Not applicable: there is no on-screen keyboard to wait for, and the field takes typing as soon as it has focus
3. Move away and come back to the field
4. Press the space bar or Enter on the "Postcode" label and wait three seconds

## Notes

Every app has a text field with the visible text "Postcode" beside it. The field should announce its name as "Postcode".

In test 1, listen for "Postcode" being announced twice: once for the visible text and once as the field's name. In most apps the visible text is a stop of its own.

The SwiftUI app has two fields, each under its own caption. Do tests 2 and 3 on both.

Test 4 is for the apps where "Postcode" is a stop of its own. The Jetpack Compose app has no separate label.

On the Mac, test 2 does not apply.

## Logging the results

Log one file for each platform in [aria-labelledby/results/](results/). To see a full example of a test file, see the [README](../../README.md#how-a-result-is-written-down).

Log:

1. The technical information in the frontmatter

2. Each test as a heading

3. What was announced, word-for-word
