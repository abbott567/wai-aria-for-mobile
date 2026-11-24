---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web.

Give the element a descriptive `accessibilityLabel`. VoiceOver will announce the assigned label along with the element's role.

## An icon with no text

VoiceOver announces "Search, button".

{{ do }}

## Visible text replaced

VoiceOver announces "Close, button". The "X" is not read.

{{ do }}

## Docs

- [UIKit: accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)
