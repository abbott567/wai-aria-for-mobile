---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web.

Add `aria-label`, or `accessibilityLabel`, to the element. It becomes the iOS label and the Android content description.

## An icon with no text

VoiceOver announces "Search, button". TalkBack announces "Search, button, double tap to activate".

{{ do }}

## Visible text replaced

VoiceOver announces "Close, button". TalkBack announces "Close, button, double tap to activate". Neither reads the "X".

{{ do }}

## Docs

- [React Native: aria-label](https://reactnative.dev/docs/accessibility#aria-label)
- [React Native: accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)
