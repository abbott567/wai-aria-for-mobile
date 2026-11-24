---
web: Removes an element, and all of its children, from the accessibility tree, so nothing is announced.
finished: 2026-11-23
order: 3
source: accessibility-focusable
earlier: The results from 21 November 2026, for the hidden star the apps showed then, are in the repository's history.
---
## Why

Decorative or redundant elements can create noise for screen reader users. For example, an icon beside written text which already explains what the icon represents. Hiding decorative or repetitive information improves the experience for people who cannot see the screen.

## On mobile

Behaviour can be replicated exactly on every framework. However, Jetpack Compose needs a different implementation depending on whether you want to just hide one element or to also include its children.

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-hidden), which gives three values. The descriptions are the specification's own words.

| Value | What it means |
| --- | --- |
| `true` | "The element is hidden from the accessibility API." |
| `false` | "The element is exposed to the accessibility API as if it was rendered." |
| `undefined` (the default) | "The element's hidden state is determined by the user agent based on whether it is rendered." |

The specification adds three things.

1. An element is hidden if it, or any of the elements it sits inside, has `aria-hidden` set to `true`.

2. `aria-hidden="false"` "is known to work inconsistently in browsers".

3. Authors who hide visible content "MUST ensure that identical or equivalent meaning and functionality is exposed to assistive technologies".

[ARIA in HTML](https://www.w3.org/TR/html-aria/#docconformance-attr) adds one more: authors may use `aria-hidden` on any element "with the exception of focusable elements and the body element".

## Test examples

Every test app has an example for the values `true`, `false` and not set. Each one sits beside the text "Featured item". Every star apart from the one in example 6 has the name "Star", so it would be read if nothing hid it.

1. **Hidden image** (`aria-hidden="true"`): A star, which is hidden. Only "Featured item" should be announced.

2. **Hidden text** (`aria-hidden="true"`): The word "New", which is hidden. Only "Featured item" should be announced.

3. **Hidden with everything inside it** (`aria-hidden="true"`, on a group): A star and the word "New", hidden together. Only "Featured item" should be announced.

4. **Set to not hidden** (`aria-hidden="false"`): A star, set to not hidden. It should be announced the same as in example 5.

5. **Not set** (the default): A star, with nothing set.

6. **Not set, with no name** (the default): A star with no name and nothing set, like an image with no `alt` on the web. Whether it is read shows whether a decorative image needs hiding at all.

Every app also shows a mistake, under the caption "Don't: hide a control": a "Save" button that is hidden, so that what goes wrong can be heard. The Jetpack Compose app shows one more, under "Don't: hide a group with hideFromAccessibility".
