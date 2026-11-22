# Tests for `aria-labelledby`

Do each test and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both sets, so every result can be compared like for like.

## Mobile

1. Swipe right through everything below the title.
2. Double tap the "Postcode" field and wait for the keyboard.
3. Swipe away and come back to the field.
4. Double tap the "Postcode" label. Wait three seconds.

## Web

1. Move right through everything below the heading.
2. Not applicable: there is no on-screen keyboard to wait for, and the field takes typing as soon as it has focus.
3. Move away and come back to the field.
4. Press the space bar or Enter on the "Postcode" label. Wait three seconds.

## Good to know

In test 1, listen for "Postcode" being said twice: once on its own and once as the field's name. SwiftUI has two fields, under "Pair the label with the field" and "Use LabeledContent": do tests 2 and 3 on both. Test 4 is for the apps where "Postcode" is a stop of its own; Compose has no separate label.

## Where the results go

One file for each place tested, in [results/](results/). Each test is a heading there, word for word as it is above, with what was said under it. The layout is explained in the [README](../../README.md#how-a-result-is-written-down).
