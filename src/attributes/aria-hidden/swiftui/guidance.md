---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Add `.accessibilityHidden()` to the element, with an argument of `true` or `false`.

## Hidden image

VoiceOver announces "Featured item". Touching the star announces "Featured item" too, as VoiceOver focuses the whole element. The star itself is never announced.

{{ do }}

## Hidden text

VoiceOver announces "Featured item". Touching "New" announces "Featured item" too, as VoiceOver focuses the whole element. The text which reads "New" is never announced.

{{ do }}

## Hidden with everything inside it

VoiceOver announces "Featured item". Touching the star announces "Featured item" too, as VoiceOver focuses the whole element. The star itself is never announced.

{{ do }}

## Set to not hidden

VoiceOver announces "Star, image", then "Featured item". Touching the star announces "Star, image" as VoiceOver focuses it as its own element.

{{ do }}

## Not set

VoiceOver announces "Star, image", then "Featured item", the same as when set to not hidden. Touching the star announces nothing: it can be reached by swiping, but not by touch. Setting `.accessibilityHidden(false)`, as in "Set to not hidden", made the star reachable by touch as well.

{{ do }}

## Not set, with no name

A star with no name and nothing set. VoiceOver announces "Favourite, image", then "Featured item". SwiftUI reads an icon with no name, using a name of its own for the icon, so a decorative image needs hiding, as on the web. Touching the star announced nothing.

Do not leave a decorative image like this. Hide it, as in "Hidden image".

{{ dont }}

## Don't: hide a control

Do not hide a control, as VoiceOver cannot reach it at all, and all of its functionality is lost for VoiceOver users. When tested in November 2026, VoiceOver announced only "Featured item", and the "Save" button could not be reached by swiping or by touch.

{{ dont }}

## Docs

- [SwiftUI: accessibilityHidden](https://developer.apple.com/documentation/swiftui/view/accessibilityhidden(_:))
