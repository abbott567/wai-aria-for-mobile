---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Set `accessibilityElementsHidden` on the element. It hides the element and everything inside it. An image (`UIImageView`) is not read at all unless it is made an accessibility element, so every star here is one, with a name.

## Hidden image

VoiceOver announces "Featured item". Touching the star announces nothing.

{{ do }}

## Hidden text

VoiceOver announces "Featured item". Touching "New" announces nothing.

{{ do }}

## Hidden with everything inside it

VoiceOver announces "Featured item". Touching the star or "New" announces nothing.

{{ do }}

## Set to not hidden

VoiceOver announces "Star, image", then "Featured item". Touching the star announces "Star, image".

{{ do }}

## Not set

VoiceOver announces "Star, image", then "Featured item", the same as when set to not hidden. Touching the star announces "Star, image".

{{ do }}

If an image is truly decorative, do not make it an accessibility element with an `accessibilityLabel` without hiding it. It is then read, as heard above.

## Not set, with no name

A star with no name and nothing set. VoiceOver announces only "Featured item", and touching the star announces nothing. An image in UIKit is silent until it is made an accessibility element, so a decorative image needs nothing doing to it.

{{ do }}

## Don't: hide a control

Do not hide a control, as VoiceOver cannot reach it at all, so all of its functionality is lost for VoiceOver users. When tested in November 2026, VoiceOver announced only "Featured item", and touching the "Save" button announced nothing.

{{ dont }}

## Docs

- [UIKit: accessibilityElementsHidden](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityelementshidden)
- [UIKit: isAccessibilityElement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/isaccessibilityelement)
