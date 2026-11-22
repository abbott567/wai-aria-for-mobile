# Tests for `aria-checked`

Do each test and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both sets, so every result can be compared like for like.

## Mobile

1. Swipe right through everything below the title.
2. Double tap "Agree to terms". Wait three seconds.
3. Swipe away and come back to it.
4. Double tap "Select all". Wait three seconds.
5. Swipe away and come back to it.

## Web

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Agree to terms". Wait three seconds.
3. Move away and come back to it.
4. Press the space bar or Enter on "Select all". Wait three seconds.
5. Move away and come back to it.

## Good to know

"Select all" is the half-ticked one. UIKit and Views do not have it, so skip tests 4 and 5 there. They have two "Agree to terms" each instead: do tests 2 and 3 on both.

## Where the results go

One file for each place tested, in [results/](results/). Each test is a heading there, word for word as it is above, with what was said under it. The layout is explained in the [README](../../README.md#how-a-result-is-written-down).
