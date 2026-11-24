---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web. It takes two modifiers: `hideFromAccessibility()` hides one element, and an empty `clearAndSetSemantics { }` hides a group and everything inside it.

Add `Modifier.semantics { hideFromAccessibility() }` to the element. This replaced the older `invisibleToUser()`. There is no setting for "not hidden": leaving the modifier off is the only way to expose it.

## Hidden image

TalkBack announces "Featured item". Touching the star announces nothing.

{{ do }}

## Hidden text

TalkBack announces "Featured item". Touching "New" announces nothing.

{{ do }}

## Hidden with everything inside it

`hideFromAccessibility()` hides only the element it is on, so for a group, use an empty `clearAndSetSemantics { }`. It wipes everything inside the group.

TalkBack announces "Featured item". Touching the star or "New" announces nothing.

{{ do }}

## Set to not hidden

Compose has no setting for "not hidden", so this is the same code as "Not set". TalkBack announces "Star, image", then "Featured item". Touching the star announces "Star, image".

{{ do }}

## Not set

TalkBack announces "Star, image", then "Featured item", the same as when set to not hidden. Touching the star announces "Star, image".

{{ do }}

## Not set, with no name

A star with no name and nothing set. TalkBack announces only "Featured item", and touching the star announces nothing, so a decorative icon with no description needs nothing doing to it.

Compose asks for a description on every icon. `null` gives it none.

{{ do }}

## Don't: hide a control

Do not hide a control. In Compose it is only partly hidden, because `hideFromAccessibility()` does not hide the text inside the button. When tested in November 2026, swiping skipped the "Save" button, but touching it announced "Save", with no sign that it is a button.

{{ dont }}

## Don't: hide a group with hideFromAccessibility

Do not rely on `hideFromAccessibility()` to hide what is inside an element. It hides that element only. When tested in November 2026, TalkBack announced "Star, image", then "New", then "Featured item", and touching the star or "New" announced them too.

{{ dont }}

## Docs

- [Jetpack Compose: semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)
- [Jetpack Compose: clearAndSetSemantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)
