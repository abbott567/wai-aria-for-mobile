# Tests for `aria-hidden`

Do each test and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both sets, so every result can be compared like for like.

## Mobile

1. Swipe right through everything that makes up each element
2. Put a finger on each star, each "New" and the "Save" button

## Web

1. Move right through everything that makes up each element
2. Press Tab to try to move focus onto each star, each "New" and the "Save" button

## Notes

Every app has the same six examples, each with the text "Featured item":

1. Hidden image: A star, which is hidden.
2. Hidden text: The word "New", which is hidden.
3. Hidden with everything inside it: A star and the word "New", hidden together.
4. Set to not hidden: A star, set to not hidden.
5. Not set: A star, with nothing set.
6. Not set, with no name: A star with no name and nothing set, like an image with no `alt` on the web.
7. Don't: hide a control: A "Save" button, which is hidden. It is a mistake shown on purpose, so that what goes wrong can be heard.

Every star apart from the one in example 6 has the name "Star", so it would be read if nothing hid it.

The Jetpack Compose app has one more example, last on the screen, under "Don't: hide a group with hideFromAccessibility". It is a mistake shown on purpose, so that what goes wrong can be heard.

Every test covers every example, in the order they are on the screen, with each example under its caption.

In examples 1 to 3, only "Featured item" should be announced, and putting a finger on what is hidden should say nothing.

In examples 4 and 5, listen for whether the star sounds the same in both. The specification says "not hidden" means the same as not set.

In example 6, listen for whether the star is read at all. That shows whether a decorative image needs hiding on that platform.

In example 7, listen for whether the "Save" button can be reached at all, by swiping, by touch or by Tab.

## Logging the results

Log one file for each place tested, in the `results` folder of its framework, such as [flutter/results/](flutter/results/). The Mac's file goes in [web/results/](web/results/). To see a full example of a test file, see [CONTRIBUTING.md](../../CONTRIBUTING.md#how-a-result-is-written-down).

Log:

1. The technical information in the frontmatter

2. Each test as a heading

3. What was announced, word-for-word
