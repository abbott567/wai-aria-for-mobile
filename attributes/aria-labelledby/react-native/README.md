# `aria-labelledby` in React Native

**On the web:** Names an element from the text of one or more other elements, such as a visible label beside a field.

This page is the React Native part of the [`aria-labelledby` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the React Native test app. What a screen reader announces is quoted from the [test results](#test-results).

**Workaround**: On Android, `aria-labelledby` links a field to one label. On iOS nothing links them, so the name has to be written into the field with `accessibilityLabel`. A name made from more than one text has to be written in on both phones, because Android only links the first one.

Give the label a `nativeID` and set `aria-labelledby` to it on the field, which names the field on Android. Also set `accessibilityLabel` on the field to the same text, which names it on iOS.

## Named by one text element

VoiceOver announces "Postcode, text field, double tap to edit" for the field. TalkBack announces "Postcode, edit box for Postcode, double tap to edit text", followed by its usual hints. On Android both settings apply, so the name is said twice.

Do:
```tsx
<Text nativeID="postcode-label">Postcode</Text>
<TextInput
  aria-labelledby="postcode-label"
  accessibilityLabel="Postcode"
  value={postcode}
  onChangeText={setPostcode}
/>
```

## Named by two text elements

`aria-labelledby` takes one id, so the list of two goes in `accessibilityLabelledBy`. React Native's own source says that on Android only the first id in the list is used.

VoiceOver announces "Amount in pounds, text field, double tap to edit" for the field. TalkBack announces "Amount in pounds, edit box for Amount, double tap to edit text", followed by its usual hints.

On Android, the announcement "Edit box for Amount" shows that Android will only link the field to the first ID. "In pounds" is only announced because it is also written into `accessibilityLabel`.

Do:
```tsx
<Text nativeID="amount-label">Amount</Text>
<TextInput
  accessibilityLabelledBy={['amount-label', 'amount-unit']}
  accessibilityLabel="Amount in pounds"
  value={amount}
  onChangeText={setAmount}
/>
<Text nativeID="amount-unit">in pounds</Text>
```

## Reading order on the iPhone

On the iPhone, VoiceOver reached each field before its label, even though the label comes first on screen and in the code. This was heard on 21 and 23 November 2026, with both examples: the "Amount" field came before both "Amount" and "in pounds". The names were read correctly; only the order was back to front. A way to fix it has not been tested.

## Docs

- [React Native: nativeID](https://reactnative.dev/docs/view#nativeid)
- [React Native: aria-labelledby](https://reactnative.dev/docs/accessibility#aria-labelledby-android)
- [React Native: accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, React Native, VoiceOver | [results/react-native-ios.md](results/react-native-ios.md) | 23 Nov 2026 |
| Android, React Native, TalkBack | [results/react-native-android.md](results/react-native-android.md) | 23 Nov 2026 |

Back to [`aria-labelledby`](../README.md).
