# Tests for `aria-hidden`

Do each test and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both sets, so every result can be compared like for like.

## Mobile

1. Swipe right through everything that makes up each element
2. Put a finger on the star

## Web

1. Move right through everything that makes up each element
2. Try to move focus onto the star with the keyboard

## Notes

Every app has a decorative star beside the text "Featured item". Only "Featured item" should be announced.

In test 2, log "nothing" if the star is silent, which is the right result.

The UIKit app has two stars, each under its own caption. Do test 2 on both, and touch the word "New" beside the second star as well, since it is hidden with it.

## Logging the results

Log one file for each platform in [aria-hidden/results/](results/). To see a full example of a test file, see the [README](../../README.md#how-a-result-is-written-down).

Log:

1. The technical information in the frontmatter

2. Each test as a heading

3. What was announced, word-for-word
