---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Add `aria-hidden` to the element, with `true` or `false`. React Native has no icons of its own, so the star is an image with `alt` text.

## Hidden image

VoiceOver and TalkBack both announce "Featured item". Touching the star announces nothing on either phone.

{{ do }}

## Hidden text

VoiceOver and TalkBack both announce "Featured item". Touching "New" announces nothing on either phone.

{{ do }}

## Hidden with everything inside it

VoiceOver and TalkBack both announce "Featured item". Touching the star or "New" announces nothing on either phone.

{{ do }}

## Set to not hidden

VoiceOver announces "Star", without "image", then "Featured item". TalkBack announces "Star, image", then "Featured item". Touching the star announces the same as swiping to it, on both phones.

{{ do }}

## Not set

VoiceOver announces "Star", then "Featured item", and TalkBack "Star, image", then "Featured item": on both phones, the same as when set to not hidden. Touching the star announces the same as swiping to it.

{{ do }}

## Not set, with no name

A star with no name and nothing set. VoiceOver and TalkBack both announce only "Featured item", and touching the star announces nothing, so a decorative image with no `alt` needs nothing doing to it on either phone.

{{ do }}

## Don't: hide a control

Do not hide a control, as neither screen reader can reach it at all, so all of its functionality is lost for screen reader users. When tested in November 2026, VoiceOver and TalkBack both announced only "Featured item", and touching the "Save" button announced nothing.

{{ dont }}

## Docs

- [React Native: aria-hidden](https://reactnative.dev/docs/accessibility#aria-hidden)
- [React Native: Image alt](https://reactnative.dev/docs/image#alt)
