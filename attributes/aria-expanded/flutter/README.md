# `aria-expanded` in Flutter

**On the web:** A control which shows and hides additional content announces whether it is expanded or collapsed. It announces when targeted and on a state change.

This page is the Flutter part of the [`aria-expanded` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Flutter test app. What a screen reader announces is quoted from the [test results](#test-results).

**Workaround**: Flutter's `expanded` property works with TalkBack, which announces the state when the button is reached and when it changes. VoiceOver is not given it at all, so on iOS the state has to be written into the label.

Set `expanded` on the button's `Semantics`. On iOS, also set its `label` to the button's name followed by "collapsed" or "expanded", with `excludeSemantics` and `onTap`, so that the label takes the place of the button's own text and tap.

## Collapsed or expanded

VoiceOver announces "Delivery options, collapsed, button". After a double tap it announces "Delivery options, expanded", and after another, "Delivery options, collapsed". Coming back to it while it is expanded, it announces "Delivery options, expanded, button".

TalkBack announces "Collapsed, delivery options, button, double tap to activate". After a double tap it announces "Fully expanded", and after another, "Collapsed". Coming back to it while it is expanded, it announces "Fully expanded, delivery options, button, double tap to activate".

On both phones the text it shows, "Standard delivery takes 3 to 5 working days", is reached next to it.

Do:
```dart
Semantics(
  button: true,
  expanded: delivery,
  label: Platform.isIOS ? 'Delivery options, ${delivery ? 'expanded' : 'collapsed'}' : null,
  excludeSemantics: Platform.isIOS,
  onTap: Platform.isIOS ? toggleDelivery : null,
  child: deliveryOptions,   // the visible button, which calls toggleDelivery when tapped
),
if (delivery) const Text('Standard delivery takes 3 to 5 working days.'),
```

## Not set

VoiceOver announces "Contact us, button", with nothing about being expanded or collapsed. A double tap announces "Contact us". TalkBack announces "Contact us, button, double tap to activate", and a double tap announces nothing.

Leave the state unset only when the button does not show or hide anything. If it does, it needs a state. See "Don't: leave the state off".

Do:
```dart
Semantics(
  button: true,
  child: contactUs,   // the visible button
)
```

## Don't: leave the state off

Do not show or hide content without giving the button a state. When tested in November 2026, VoiceOver announced only "Returns policy, button", and a double tap announced "Returns policy". TalkBack announced "Returns policy, button, double tap to activate", and a double tap announced nothing. The user is never told that there is more to read.

Don't:
```dart
Semantics(
  button: true,
  child: returnsPolicy,   // the visible button, which shows or hides the policy
),
if (returns) const Text('You can return an item within 30 days.'),
```

## Don't: rely on expanded on iOS

Do not use `expanded` on its own on iOS. When tested on 23 November 2026, VoiceOver announced "Delivery options, button" whether it was collapsed or expanded, and only "Delivery options" when it changed. Nothing about its state was announced at all. The current app does not show this.

Don't:
```dart
Semantics(
  button: true,
  expanded: delivery,
  child: deliveryOptions,
)
```

## Don't: put the state in the label on Android

Do not write the state into the label on Android as well. When tested on 23 November 2026, TalkBack announced "Delivery options collapsed, button, double tap to activate", but nothing when it changed, where `expanded` gives "Fully expanded" and "Collapsed". The current app does not show this.

Don't:
```dart
Semantics(
  button: true,
  label: 'Delivery options, ${delivery ? 'expanded' : 'collapsed'}',
  excludeSemantics: true,
  onTap: toggleDelivery,
  child: deliveryOptions,
)
```

## Docs

- [Flutter: SemanticsProperties.expanded](https://api.flutter.dev/flutter/semantics/SemanticsProperties/expanded.html)
- [Flutter: SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)
- [Flutter: Semantics.excludeSemantics](https://api.flutter.dev/flutter/widgets/Semantics/excludeSemantics.html)
- [Dart: Platform](https://api.dart.dev/dart-io/Platform-class.html)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, Flutter, VoiceOver | [results/flutter-ios.md](results/flutter-ios.md) | 23 Nov 2026 |
| Android, Flutter, TalkBack | [results/flutter-android.md](results/flutter-android.md) | 23 Nov 2026 |

Back to [`aria-expanded`](../README.md).
