# Tests for `aria-checked`

Do each test and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both sets, so every result can be compared like for like.

## Mobile

1. Swipe right through everything that makes up each element
2. Double tap "Agree to terms" and wait three seconds
3. Swipe away and come back to it
4. Double tap "Select all" and wait three seconds
5. Swipe away and come back to it

## Web

1. Move right through everything that makes up each element
2. Press the space bar or Enter on "Agree to terms" and wait three seconds
3. Move away and come back to it
4. Press the space bar or Enter on "Select all" and wait three seconds
5. Move away and come back to it

## Notes

Most apps have the same two examples:

1. Agree to terms: A checkbox that starts ticked, and unticks when pressed
2. Select all: A half-ticked checkbox, which does not change when pressed

The UIKit and Android Views apps have no "Select all", so tests 4 and 5 do not apply there. They have two "Agree to terms" each instead, under their own captions. Do tests 2 and 3 on both.

## Logging the results

Log one file for each platform in [aria-checked/results/](results/). To see a full example of a test file, see the [README](../../README.md#how-a-result-is-written-down).

Log:

1. The technical information in the frontmatter

2. Each test as a heading

3. What was announced, word-for-word
