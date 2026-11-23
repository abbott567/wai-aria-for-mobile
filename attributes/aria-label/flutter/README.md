# `aria-label` in Flutter

**On the web:** Gives an element an accessible name that replaces its content. The name is announced by screen readers and used for "say what you see" features when using voice recognition.

This page is the Flutter part of the [`aria-label` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Flutter test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web.

Wrap the element in `Semantics(label: ...)`. It becomes the iOS label and the Android content description. Wrap what is inside it in `ExcludeSemantics`, so that the label is the only name the element has.

## An icon with no text

VoiceOver announces "Search, button". TalkBack announces "Search, button, double tap to activate".

Do:
```dart
Semantics(
  label: 'Search',
  button: true,
  child: GestureDetector(
    onTap: search,
    child: const ExcludeSemantics(child: Icon(Icons.search)),
  ),
)
```

## Visible text replaced

VoiceOver announces "Close, button". TalkBack announces "Close, button, double tap to activate". Neither reads the "X".

Do:
```dart
Semantics(
  label: 'Close',
  button: true,
  child: GestureDetector(
    onTap: close,
    child: const ExcludeSemantics(child: Text('X')),
  ),
)
```

## Labels read in an American accent

On a Pixel set to British English, TalkBack read the label "Search" in an American accent, and its own words, "button, double tap to activate", in the phone's British voice. This was heard on 20 November 2026, and happens on every screen of the test app. Like a new Flutter app, the test app does not list the languages it supports, so Flutter treats it as American English. TalkBack reads each element in the language it is given, so the app's labels and TalkBack's own words can come out in different accents. Listing the app's languages, with their region, is the likely fix.

## Docs

- [Flutter: Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)
- [Flutter: SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)
- [Flutter: ExcludeSemantics](https://api.flutter.dev/flutter/widgets/ExcludeSemantics-class.html)
- [Why TalkBack keeps switching accents](https://www.craigabbott.co.uk/blog/2026/why-talkback-keeps-switching-accents/)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, Flutter, VoiceOver | [results/flutter-ios.md](results/flutter-ios.md) | 22 Nov 2026 |
| Android, Flutter, TalkBack | [results/flutter-android.md](results/flutter-android.md) | 22 Nov 2026 |

Back to [`aria-label`](../README.md).
