# `aria-hidden` in Flutter

**On the web:** Removes an element, and all of its children from the accessibility tree, so nothing is announced.

This page is the Flutter part of the [`aria-hidden` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Flutter test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Wrap the element in `ExcludeSemantics`. It hides the element and everything inside it. `excluding: false` sets it to not hidden.

## Hidden image

VoiceOver and TalkBack both announce "Featured item". Touching the star announces nothing on either phone.

Do:
```dart
const ExcludeSemantics(
  child: Icon(Icons.star, semanticLabel: 'Star'),
)
```

## Hidden text

VoiceOver and TalkBack both announce "Featured item". Touching "New" announces nothing on either phone.

Do:
```dart
const ExcludeSemantics(
  child: Text('New'),
)
```

## Hidden with everything inside it

VoiceOver and TalkBack both announce "Featured item". Touching the star or "New" announces nothing on either phone.

Do:
```dart
const ExcludeSemantics(
  child: Row(
    children: [
      Icon(Icons.star, semanticLabel: 'Star'),
      Text(' New'),
    ],
  ),
)
```

## Set to not hidden

VoiceOver and TalkBack both announce "Star", then "Featured item". Touching the star announces "Star". On both phones the star is read by its name only, without "image".

Do:
```dart
const ExcludeSemantics(
  excluding: false,
  child: Icon(Icons.star, semanticLabel: 'Star'),
)
```

## Not set

VoiceOver and TalkBack both announce "Star", then "Featured item", the same as when set to not hidden. Touching the star announces "Star".

Do:
```dart
const Icon(Icons.star, semanticLabel: 'Star')
```

## Not set, with no name

A star with no name and nothing set. VoiceOver and TalkBack both announce only "Featured item", and touching the star announces nothing, so a decorative icon needs nothing doing to it on either phone.

Do:
```dart
const Icon(Icons.star)
```

## Don't: hide a control

Do not hide a control, as neither screen reader can reach it at all, so all of its functionality is lost for screen reader users. When tested in November 2026, VoiceOver and TalkBack both announced only "Featured item", and touching the "Save" button announced nothing.

Don't:
```dart
ExcludeSemantics(
  child: ElevatedButton(
    onPressed: save,
    child: const Text('Save'),
  ),
)
```

## Docs

- [Flutter: ExcludeSemantics](https://api.flutter.dev/flutter/widgets/ExcludeSemantics-class.html)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, Flutter, VoiceOver | [results/flutter-ios.md](results/flutter-ios.md) | 23 Nov 2026 |
| Android, Flutter, TalkBack | [results/flutter-android.md](results/flutter-android.md) | 23 Nov 2026 |

Back to [`aria-hidden`](../README.md).
