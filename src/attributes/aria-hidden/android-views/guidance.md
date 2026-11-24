---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Set `importantForAccessibility` on the element. `IMPORTANT_FOR_ACCESSIBILITY_NO` hides the element itself. `IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS` also hides everything inside it.

## Hidden image

TalkBack announces "Featured item". Touching the star announces nothing.

{{ do }}

## Hidden text

TalkBack announces "Featured item". Touching "New" announces nothing.

{{ do }}

## Hidden with everything inside it

TalkBack announces "Featured item". Touching the star or "New" announces nothing.

{{ do }}

## Set to not hidden

TalkBack announces "Star, image", then "Featured item". Touching the star announces "Star, image".

{{ do }}

## Not set

TalkBack announces "Star, image", then "Featured item", the same as when set to not hidden. Touching the star announces "Star, image".

{{ do }}

## Not set, with no name

A star with no name and nothing set. TalkBack announces only "Featured item", and touching the star announces nothing, so a decorative image with no `contentDescription` needs nothing doing to it.

{{ do }}

## Don't: hide a control

Do not hide a control, as TalkBack cannot reach it at all, so all of its functionality is lost for TalkBack users. When tested in November 2026, TalkBack announced only "Featured item", and touching the "Save" button announced nothing.

{{ dont }}

## Docs

- [Android Views: View.setImportantForAccessibility](https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int))
