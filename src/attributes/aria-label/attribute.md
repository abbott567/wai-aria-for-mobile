---
web: Gives an element an accessible name that replaces its content. The name is announced by screen readers and used for "say what you see" features when using voice recognition.
finished: 2026-11-22
order: 1
source: accessibility-label
---
## Why

Every platform has a property that gives an element an accessible name. This allows screen readers to announce something meaningful for people who cannot see the screen, and allows people using voice control to use "say what you see" features.

## On mobile

Behaviour can be replicated exactly, though it can be a little trickier on Jetpack Compose.

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-label).

| Value | What it means |
| --- | --- |
| A string | The text that names the element. There is no default and no fixed list of values |

The specification adds two things.

1. If the label text is already visible on the screen, authors should name the element from it with `aria-labelledby` and not repeat it in `aria-label`.

2. Where an element has both, `aria-labelledby` wins.

## Test examples

A string has no list of values to cover. What matters is the two things a label can do, so every test app has the following two examples:

1. **An icon with no text** (`aria-label="Search"`): An icon-only button which should announce its name as "Search".

2. **Visible text replaced** (`aria-label="Close"`): A button that shows the letter "X", but should announce its name as "Close".

The Jetpack Compose app also shows a mistake, under the caption "Don't: the ordinary semantics modifier", so that what goes wrong can be heard.
