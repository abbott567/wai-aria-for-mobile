---
rating: Workaround
---
On Android, `aria-labelledby` links a field to one label. On iOS nothing links them, so the name has to be written into the field with `accessibilityLabel`. A name made from more than one text has to be written in on both phones, because Android only links the first one.

Give the label a `nativeID` and set `aria-labelledby` to it on the field, which names the field on Android. Also set `accessibilityLabel` on the field to the same text, which names it on iOS.

## Named by one text element

VoiceOver announces "Postcode, text field, double tap to edit" for the field. TalkBack announces "Postcode, edit box for Postcode, double tap to edit text", followed by its usual hints. On Android both settings apply, so the name is said twice.

{{ do }}

## Named by two text elements

`aria-labelledby` takes one id, so the list of two goes in `accessibilityLabelledBy`. React Native's own source says that on Android only the first id in the list is used.

VoiceOver announces "Amount in pounds, text field, double tap to edit" for the field. TalkBack announces "Amount in pounds, edit box for Amount, double tap to edit text", followed by its usual hints.

On Android, the announcement "Edit box for Amount" shows that Android will only link the field to the first id. "In pounds" is only announced because it is also written into `accessibilityLabel`.

{{ do }}

## Reading order on the iPhone

On the iPhone, VoiceOver reached each field before its label, even though the label comes first on screen and in the code. This was heard on 21 and 23 November 2026, with both examples: the "Amount" field came before both "Amount" and "in pounds". The names were read correctly; only the order was back to front. A way to fix it has not been tested.

## Docs

- [React Native: nativeID](https://reactnative.dev/docs/view#nativeid)
- [React Native: aria-labelledby](https://reactnative.dev/docs/accessibility#aria-labelledby-android)
- [React Native: accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)
