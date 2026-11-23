# `aria-label` in React Native

**On the web:** Gives an element an accessible name that replaces its content. The name is announced by screen readers and used for "say what you see" features when using voice recognition.

This page is the React Native part of the [`aria-label` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the React Native test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web.

Add `aria-label`, or `accessibilityLabel`, to the element. It becomes the iOS label and the Android content description.

## An icon with no text

VoiceOver announces "Search, button". TalkBack announces "Search, button, double tap to activate".

Do:
```tsx
<Pressable role="button" aria-label="Search" onPress={search}>
  <SearchIcon />
</Pressable>
```

## Visible text replaced

VoiceOver announces "Close, button". TalkBack announces "Close, button, double tap to activate". Neither reads the "X".

Do:
```tsx
<Pressable role="button" aria-label="Close" onPress={close}>
  <Text>X</Text>
</Pressable>
```

## Docs

- [React Native: aria-label](https://reactnative.dev/docs/accessibility#aria-label)
- [React Native: accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, React Native, VoiceOver | [results/react-native-ios.md](results/react-native-ios.md) | 22 Nov 2026 |
| Android, React Native, TalkBack | [results/react-native-android.md](results/react-native-android.md) | 22 Nov 2026 |

Back to [`aria-label`](../README.md).
