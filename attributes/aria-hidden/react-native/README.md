# `aria-hidden` in React Native

**On the web:** Removes an element, and all of its children from the accessibility tree, so nothing is announced.

This page is the React Native part of the [`aria-hidden` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the React Native test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Add `aria-hidden` to the element, with `true` or `false`. React Native has no icons of its own, so the star is an image with `alt` text.

## Hidden image

VoiceOver and TalkBack both announce "Featured item". Touching the star announces nothing on either phone.

Do:
```tsx
<Image source={star} alt="Star" aria-hidden />
```

## Hidden text

VoiceOver and TalkBack both announce "Featured item". Touching "New" announces nothing on either phone.

Do:
```tsx
<Text aria-hidden>New</Text>
```

## Hidden with everything inside it

VoiceOver and TalkBack both announce "Featured item". Touching the star or "New" announces nothing on either phone.

Do:
```tsx
<View aria-hidden>
  <Image source={star} alt="Star" />
  <Text>New</Text>
</View>
```

## Set to not hidden

TalkBack announces "Star, image", then "Featured item". VoiceOver announces "Star", without "image", then "Featured item". Touching the star announces the same as swiping to it, on both phones.

Do:
```tsx
<Image source={star} alt="Star" aria-hidden={false} />
```

## Not set

TalkBack announces "Star, image", then "Featured item", and VoiceOver "Star", then "Featured item": on both phones, the same as when set to not hidden. Touching the star announces the same as swiping to it.

Do:
```tsx
<Image source={star} alt="Star" />
```

## Not set, with no name

A star with no name and nothing set. VoiceOver and TalkBack both announce only "Featured item", and touching the star announces nothing, so a decorative image with no `alt` needs nothing doing to it on either phone.

Do:
```tsx
<Image source={star} />
```

## Don't: hide a control

Do not hide a control, as neither screen reader can reach it at all, so all of its functionality is lost for screen reader users. When tested in November 2026, VoiceOver and TalkBack both announced only "Featured item", and touching the "Save" button announced nothing.

Don't:
```tsx
<Pressable role="button" aria-hidden onPress={save}>
  <Text>Save</Text>
</Pressable>
```

## Docs

- [React Native: aria-hidden](https://reactnative.dev/docs/accessibility#aria-hidden)
- [React Native: Image alt](https://reactnative.dev/docs/image#alt)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, React Native, VoiceOver | [results/react-native-ios.md](results/react-native-ios.md) | 23 Nov 2026 |
| Android, React Native, TalkBack | [results/react-native-android.md](results/react-native-android.md) | 23 Nov 2026 |

Back to [`aria-hidden`](../README.md).
