---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Wrap the element in `ExcludeSemantics`. It hides the element and everything inside it. `excluding: false` sets it to not hidden.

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

VoiceOver and TalkBack both announce "Star", then "Featured item". Touching the star announces "Star". On both phones the star is read by its name only, without "image".

{{ do }}

## Not set

VoiceOver and TalkBack both announce "Star", then "Featured item", the same as when set to not hidden. Touching the star announces "Star".

{{ do }}

## Not set, with no name

A star with no name and nothing set. VoiceOver and TalkBack both announce only "Featured item", and touching the star announces nothing, so a decorative icon needs nothing doing to it on either phone.

{{ do }}

## Don't: hide a control

Do not hide a control, as neither screen reader can reach it at all, so all of its functionality is lost for screen reader users. When tested in November 2026, VoiceOver and TalkBack both announced only "Featured item", and touching the "Save" button announced nothing.

{{ dont }}

## Docs

- [Flutter: ExcludeSemantics](https://api.flutter.dev/flutter/widgets/ExcludeSemantics-class.html)
