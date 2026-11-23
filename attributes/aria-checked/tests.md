# Tests for `aria-checked`

Do each test and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both sets, so every result can be compared like for like.

## Mobile

1. Swipe right through everything that makes up each element
2. Double tap each example and wait three seconds
3. Swipe away and come back to each example
4. Double tap each example again and wait three seconds

## Web

1. Move right through everything that makes up each element
2. Press the space bar on each example and wait three seconds
3. Move away and come back to each example
4. Press the space bar on each example again and wait three seconds

## Notes

Every app has the same four examples:

1. Checked or unchecked: "Agree to terms", a checkbox that starts checked. Each press unchecks or checks it.
2. Indeterminate: "Select all", a checkbox that starts indeterminate. A press checks it, and after that it checks and unchecks like the first.
3. Not set: "Read the terms", a plain button that cannot be checked.
4. Don't: leave the state off: "Remember me", a checkbox with a checkmark drawn on it, but no state given to the screen reader. It is a mistake shown on purpose, so that what goes wrong can be heard.

Every test covers every example, in the order they are on the screen, with each example under its caption.

"Read the terms" does nothing when pressed, so in tests 2 and 4 it should say nothing about being checked.

In test 1, listen for whether each checkbox says whether it is checked, and whether "Read the terms" says nothing about being checked.

In tests 2 and 4, listen for whether the new state is announced when it changes.

Do tests 2, 3 and 4 on one example before moving on to the next, so that each test follows on from the one before.

## Logging the results

Log one file for each place tested, in the `results` folder of its framework, such as [flutter/results/](flutter/results/). The Mac's file goes in [web/results/](web/results/). To see a full example of a test file, see [CONTRIBUTING.md](../../CONTRIBUTING.md#how-a-result-is-written-down).

Log:

1. The technical information in the frontmatter

2. Each test as a heading

3. What was announced, word-for-word
