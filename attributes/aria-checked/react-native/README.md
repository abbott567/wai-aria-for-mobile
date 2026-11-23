# `aria-checked` in React Native

**On the web:** The checked, unchecked or mixed state of a checkbox-like control, announced on focus and on change.

This page is the React Native part of the [`aria-checked` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the React Native test app. What a screen reader announces is quoted from the [test results](#test-results).

**Similar**: It can be done, and both screen readers announce a checkbox. But on Android nothing is announced at the moment it changes, and an indeterminate checkbox still says "mixed" once it is checked.

Give the control `role="checkbox"` and set `aria-checked` to `true`, `false` or `"mixed"`.

## Checked or unchecked

VoiceOver announces "Agree to terms, checkbox, checked". After a double tap it announces "Agree to terms, checkbox, unchecked", and after another, "Agree to terms, checkbox, checked".

TalkBack announces "Ticked, Agree to terms, tickbox, double tap to toggle". After a double tap it announces nothing. The new state is heard only when focus comes back to it: "Not ticked, Agree to terms, tickbox, double tap to toggle".

Do:
```tsx
<Pressable role="checkbox" aria-checked={agreed} onPress={() => setAgreed(!agreed)}>
  <Text>Agree to terms</Text>
</Pressable>
```

## Indeterminate

`selectAll` starts as `"mixed"`. VoiceOver announces "Select all, checkbox, mixed". After a double tap it announces "Select all, checkbox, checked", and after another, "Select all, checkbox, unchecked".

TalkBack announces "Select all, mixed, tickbox, double tap to activate". After a double tap it announces nothing. Coming back to it once it is checked, TalkBack announces "Ticked, Select all, mixed, double tap to toggle": it still says "mixed" when it is no longer indeterminate. React Native on Android adds the word "mixed" to the name of an indeterminate checkbox, and the word stays after the state changes. With `"mixed"`, give the control an `aria-label` as well.

Do:
```tsx
<Pressable
  role="checkbox"
  aria-checked={selectAll}
  aria-label="Select all"
  onPress={() => setSelectAll(selectAll !== true)}>
  <Text>Select all</Text>
</Pressable>
```

In an earlier test app, an indeterminate checkbox with no `aria-label` was announced by TalkBack as "mixed, tick box", with no name. That has not been tested in the current app.

## Not set

VoiceOver announces "Read the terms, button", with nothing about being checked. A double tap announces "Read the terms". TalkBack announces "Read the terms, button, double tap to activate".

Leave the state unset only when the element has no visible checked or unchecked state, as with a plain button. If it shows a checkmark, it needs a state. See "Don't: leave the state off".

Do:
```tsx
<Pressable role="button" onPress={readTerms}>
  <Text>Read the terms</Text>
</Pressable>
```

## Don't: leave the state off

Do not render a checkmark without giving its state. When tested in November 2026, VoiceOver announced only "Remember me", and TalkBack "Remember me, double tap to activate", even when the checkmark changed.

Don't:
```tsx
<Pressable onPress={() => setRemember(!remember)}>
  <Text aria-hidden>{remember ? '☑' : '☐'}</Text>
  <Text>Remember me</Text>
</Pressable>
```

## Docs

- [React Native: aria-checked](https://reactnative.dev/docs/accessibility#aria-checked)
- [React Native: role](https://reactnative.dev/docs/accessibility#role)
- [React Native: aria-label](https://reactnative.dev/docs/accessibility#aria-label)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, React Native, VoiceOver | [results/react-native-ios.md](results/react-native-ios.md) | 23 Nov 2026 |
| Android, React Native, TalkBack | [results/react-native-android.md](results/react-native-android.md) | 23 Nov 2026 |

Back to [`aria-checked`](../README.md).
