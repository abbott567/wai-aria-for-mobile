# `aria-labelledby` in Flutter

**On the web:** Names an element from the text of one or more other elements, such as a visible label beside a field.

This page is the Flutter part of the [`aria-labelledby` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Flutter test app. What a screen reader announces is quoted from the [test results](#test-results).

**Workaround**: There is no API to link one element to another. Put the label in the field itself instead.

Wrap the field in `Semantics(label: ...)` with the visible label's text.

## Named by one text element

VoiceOver announces "Postcode" for the label, then "Postcode, text field, double tap to edit" for the field. TalkBack announces "Postcode", then "Edit box, Postcode, double tap to edit text", followed by its usual hints.

Do:
```dart
Row(
  children: [
    const Text('Postcode'),
    Semantics(
      label: 'Postcode',
      child: const TextField(),
    ),
  ],
)
```

## Named by two text elements

TalkBack announces "Amount", then "Edit box, Amount in pounds, double tap to edit text" for the field, followed by its usual hints, then "In pounds". VoiceOver announces "Amount", then "Amount in pounds, text field, double tap to edit", then "In pounds".

Do:
```dart
Row(
  children: [
    const Text('Amount'),
    Semantics(
      label: 'Amount in pounds',
      child: const TextField(),
    ),
    const Text('in pounds'),
  ],
)
```

## Docs

- [Flutter: Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)
- [Flutter: SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, Flutter, VoiceOver | [results/flutter-ios.md](results/flutter-ios.md) | 23 Nov 2026 |
| Android, Flutter, TalkBack | [results/flutter-android.md](results/flutter-android.md) | 23 Nov 2026 |

Back to [`aria-labelledby`](../README.md).
