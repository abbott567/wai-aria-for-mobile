# `aria-checked` in Flutter

**On the web:** The checked, unchecked or mixed state of a checkbox-like control, announced on focus and on change.

This page is the Flutter part of the [`aria-checked` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Flutter test app. What a screen reader announces is quoted from the [test results](#test-results).

**Similar**: It can be done, but on iOS VoiceOver announces a switch button that is on or off, never a checkbox. The indeterminate state is lost there: it is announced as "off", so an indeterminate checkbox tells the user it is not checked at all.

Wrap the control in `Semantics` with `checked:` and `enabled: true`, and `mixed: true` for an indeterminate checkbox.

## Checked or unchecked

TalkBack announces "Ticked, Agree to terms, tickbox, double tap to toggle". After a double tap it announces "Not ticked", and after another, "Ticked".

VoiceOver announces "Agree to terms, switch button on, double tap to toggle setting". After a double tap it announces "Off", and after another, "On".

Do:
```dart
Semantics(
  checked: agreed,
  enabled: true,
  child: agreeToTerms,   // the visible checkbox
)
```

## Indeterminate

`selectAll` starts as `null`, which stands for indeterminate. TalkBack announces "Partially ticked, Select all, tickbox, double tap to toggle". After a double tap it announces "Select all, ticked", and after another, "Not ticked".

VoiceOver announces "Select all, switch button off, double tap to toggle setting". It says "off" where it should say the checkbox is indeterminate. After a double tap it announces "On", and after another, "Off".

Do:
```dart
Semantics(
  checked: selectAll ?? false,
  mixed: selectAll == null,
  enabled: true,
  child: selectAllCheckbox,   // the visible checkbox
)
```

## Not set

TalkBack announces "Read the terms, button, double tap to activate", with nothing about being checked. VoiceOver announces "Read the terms, button", and "Read the terms" after a double tap.

Leave the state unset only when the element has no visible checked or unchecked state, as with a plain button. If it shows a checkmark, it needs a state. See "Don't: leave the state off".

Do:
```dart
Semantics(
  button: true,
  child: readTheTerms,   // the visible button
)
```

## Don't: leave the state off

Do not render a checkmark without giving its state. When tested in November 2026, TalkBack announced only "Remember me, double tap to activate", and VoiceOver "Remember me", and neither said anything when the checkmark changed.

Don't:
```dart
GestureDetector(
  onTap: () => setState(() => remember = !remember),
  child: rememberMe,   // the visible checkbox, with its checkmark rendered
)
```

## Docs

- [Flutter: Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)
- [Flutter: SemanticsProperties.checked](https://api.flutter.dev/flutter/semantics/SemanticsProperties/checked.html)
- [Flutter: SemanticsProperties.mixed](https://api.flutter.dev/flutter/semantics/SemanticsProperties/mixed.html)
- [Flutter: SemanticsProperties.enabled](https://api.flutter.dev/flutter/semantics/SemanticsProperties/enabled.html)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, Flutter, VoiceOver | [results/flutter-ios.md](results/flutter-ios.md) | 23 Nov 2026 |
| Android, Flutter, TalkBack | [results/flutter-android.md](results/flutter-android.md) | 23 Nov 2026 |

Back to [`aria-checked`](../README.md).
