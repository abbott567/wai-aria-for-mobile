# Tests for `aria-checked`

Do each test and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both sets, so every result can be compared like for like.

## Mobile

1. Swipe right through everything that makes up each element
2. Double tap each checkbox and wait three seconds
3. Swipe away and come back to each checkbox
4. Double tap each checkbox again and wait three seconds

## Web

1. Move right through everything that makes up each element
2. Press the space bar on each checkbox and wait three seconds
3. Move away and come back to each checkbox
4. Press the space bar on each checkbox again and wait three seconds

## Notes

Every app has the same four examples:

1. Ticked or not ticked: "Agree to terms", a checkbox that starts ticked. Each press unticks or ticks it.
2. Half ticked: "Select all", a checkbox that starts half ticked. A press ticks it, and after that it ticks and unticks like the first.
3. Not set: "Read the terms", a plain button that cannot be ticked.
4. Don't: leave the state off: "Remember me", a checkbox with a tick drawn on it, but no state given to the screen reader. It is a mistake shown on purpose, so that what goes wrong can be heard.

Every test covers every example, in the order they are on the screen, with each example under its caption.

"Each checkbox" means "Agree to terms", "Select all" and "Remember me". "Read the terms" is not a checkbox, so it is in test 1 only.

In test 1, listen for whether each checkbox says whether it is ticked, and whether "Read the terms" says nothing about being ticked.

In tests 2 and 4, listen for whether the new state is announced when it changes.

Do tests 2, 3 and 4 on one checkbox before moving on to the next, so that each test follows on from the one before.

## Logging the results

Log one file for each platform in [aria-checked/results/](results/). To see a full example of a test file, see the [README](../../README.md#how-a-result-is-written-down).

Log:

1. The technical information in the frontmatter

2. Each test as a heading

3. What was announced, word-for-word
