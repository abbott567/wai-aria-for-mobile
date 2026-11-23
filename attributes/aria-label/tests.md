# Tests for `aria-label`

Do each test and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both sets, so every result can be compared like for like.

## Mobile

1. Swipe right through everything that makes up each element
2. Double tap "Search" and wait three seconds
3. Double tap "Close" and wait three seconds

## Web

1. Move right through everything that makes up each element
2. Press the space bar or Enter on "Search" and wait three seconds
3. Press the space bar or Enter on "Close" and wait three seconds

## Notes

Every app has the same two examples:

1. Search: A button with an icon and no text
2. Close: A button with an "X" character as text

In test 1, listen for whether "X", or any similar word for it, is incorrectly announced. For example, "ex", "times" or "multiplication". The button should only announce "Close".

Neither button in the example apps is wired up to do anything when pressed, so tests 2 and 3 show what the screen readers announce by default when pressed.

The Jetpack Compose app has a third example, under a caption that starts "Don't". It is a mistake shown on purpose, so that what goes wrong can be heard. In test 1, write down what it announces as well. It does not need a double tap.

## Logging the results

Log one file for each place tested, in the `results` folder of its framework, such as [flutter/results/](flutter/results/). The Mac's file goes in [web/results/](web/results/). To see a full example of a test file, see [CONTRIBUTING.md](../../CONTRIBUTING.md#how-a-result-is-written-down).

Log:

1. The technical information in the frontmatter

2. Each test as a heading

3. What was announced, word-for-word
