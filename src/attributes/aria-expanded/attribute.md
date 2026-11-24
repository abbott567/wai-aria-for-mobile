---
web: A control which shows and hides additional content announces whether it is expanded or collapsed. It announces when targeted and on a state change.
finished: 2026-11-23
order: 5
source: accessibility-state
---
## Why

A control that shows or hides content should say whether the section containing the content is currently expanded or collapsed. If it does not, a person who cannot see the screen cannot understand there is additional content to see, or when it's actually being shown. Its state has to be announced when they reach it, and when it changes.

## On mobile

UIKit, from iOS 18, and Android Views, from Android 16, match the web. SwiftUI's `DisclosureGroup` announces the state, but VoiceOver also calls it a heading. Jetpack Compose, and React Native on Android, announce the state when the button is reached but not when it changes. On iOS, React Native and Flutter need the state written into the label.

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-expanded), which gives three values. The descriptions are the specification's own words.

| Value | What it means |
| --- | --- |
| `true` | "The grouping element this element owns or controls is expanded." |
| `false` | "The grouping element this element owns or controls is collapsed." |
| `undefined` (the default) | "The element does not own or control a grouping element that is expandable." |

The specification adds two things.

1. It goes on a focusable, interactive element that shows or hides content in another element, such as a button that shows or hides a section of the page, or a tree item with a branch.

2. If the content it shows or hides is not inside the element, the element should point to it with `aria-controls`.

It can be used on 12 roles: `application`, `button`, `checkbox`, `combobox`, `gridcell`, `link`, `listbox`, `menuitem`, `row`, `rowheader`, `tab` and `treeitem`.

## Test examples

Every test app has an example for the values `true`, `false` and not set. Each is a button, the most common use. The other roles it can go on are tested with those roles. `aria-controls` is left off in these tests.

1. **Collapsed or expanded** (`aria-expanded="false"` and `aria-expanded="true"`): "Delivery options", a button that starts collapsed. Each press shows or hides "Standard delivery takes 3 to 5 working days." just below it. Its state should be announced when it is reached, and again each time it changes.

2. **Not set** (the default): "Contact us", a plain button that shows or hides nothing. It should be announced as a button, with nothing about being expanded or collapsed.

Every app also shows a mistake, under the caption "Don't: leave the state off". This is "Returns policy", a button with an arrow that turns as it shows or hides "You can return an item within 30 days.", but no state is given to the screen reader.
