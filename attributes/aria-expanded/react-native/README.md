# `aria-expanded` in React Native

**On the web:** A control which shows and hides additional content announces whether it is expanded or collapsed. It announces when targeted and on a state change.

This page is the React Native part of the [`aria-expanded` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the React Native test app. What a screen reader announces is quoted from the [test results](#test-results).

**Workaround**: `aria-expanded` gives TalkBack the state, but on iOS VoiceOver says nothing while the button is collapsed. On iOS, write the state into the label instead. On Android nothing is announced at the moment the state changes.

On Android, set `aria-expanded`. On iOS, set `aria-label` to the button's name followed by "collapsed" or "expanded", and leave `aria-expanded` off: React Native adds "expanded" to what VoiceOver says, which would repeat the label. That combination has not been tested.

## Collapsed or expanded

VoiceOver announces "Delivery options, collapsed, button". After a double tap it announces "Delivery options, expanded", and after another, "Delivery options, collapsed". Coming back to it while it is expanded, it announces "Delivery options, expanded, button".

TalkBack announces "Collapsed, delivery options, button, double tap to activate, actions available use tap with three fingers to view". After a double tap it announces nothing. The new state is heard only when focus comes back to it: "Expanded, delivery options, button, double tap to activate, actions available use tap with three fingers to view".

On both phones the text it shows, "Standard delivery takes 3 to 5 working days", is reached next to it.

Do:
```tsx
<Pressable
  role="button"
  aria-expanded={Platform.OS === 'android' ? delivery : undefined}
  aria-label={Platform.OS === 'ios' ? `Delivery options, ${delivery ? 'expanded' : 'collapsed'}` : undefined}
  onPress={() => setDelivery(!delivery)}>
  <Text>Delivery options</Text>
</Pressable>
{delivery && <Text>Standard delivery takes 3 to 5 working days.</Text>}
```

## Not set

VoiceOver announces "Contact us, button", with nothing about being expanded or collapsed. A double tap announces "Contact us". TalkBack announces "Contact us, button, double tap to activate", and a double tap announces nothing.

Leave the state unset only when the button does not show or hide anything. If it does, it needs a state. See "Don't: leave the state off".

Do:
```tsx
<Pressable role="button" onPress={contactUs}>
  <Text>Contact us</Text>
</Pressable>
```

## Don't: leave the state off

Do not show or hide content without giving the button a state. When tested in November 2026, VoiceOver announced only "Returns policy, button", and a double tap announced "Returns policy". TalkBack announced "Returns policy, button, double tap to activate", and a double tap announced nothing. The user is never told that there is more to read.

Don't:
```tsx
<Pressable role="button" onPress={() => setReturns(!returns)}>
  <Text>Returns policy</Text>
</Pressable>
{returns && <Text>You can return an item within 30 days.</Text>}
```

## Don't: rely on aria-expanded on iOS

Do not use `aria-expanded` on its own on iOS. When tested on 23 November 2026, VoiceOver announced "Delivery options, button" while it was collapsed, with nothing about its state, and only "Delivery options" when it was collapsed again. Only the expanded state was announced: "Delivery options, expanded". A collapsed button sounds like a plain one. The current app does not show this; the results are in the repository's history.

Don't:
```tsx
<Pressable role="button" aria-expanded={delivery} onPress={() => setDelivery(!delivery)}>
  <Text>Delivery options</Text>
</Pressable>
```

## Docs

- [React Native: aria-expanded](https://reactnative.dev/docs/accessibility#aria-expanded)
- [React Native: aria-label](https://reactnative.dev/docs/accessibility#aria-label)
- [React Native: Platform](https://reactnative.dev/docs/platform)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, React Native, VoiceOver | [results/react-native-ios.md](results/react-native-ios.md) | 23 Nov 2026 |
| Android, React Native, TalkBack | [results/react-native-android.md](results/react-native-android.md) | 23 Nov 2026 |

Back to [`aria-expanded`](../README.md).
