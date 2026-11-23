# `aria-label`

## Why

Every platform has a property that gives an element an accessible name. This allows screen readers to announce something meaningful for people who are visually impaired, and allows people using voice controllers to use "say what you see" features.

## Overview

**On the web:** Gives an element an accessible name that replaces its content. The name is announced by screen readers and used for "say what you see" features when using voice recognition.

**On mobile:** Behaviour can be replicated exactly, though it can be a little trickier on Jetpack Compose.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [Exact](uikit/README.md) | [Exact](swiftui/README.md) | [Exact](android-views/README.md) | [Exact](jetpack-compose/README.md) | [Exact](react-native/README.md) | [Exact](flutter/README.md) |

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-label).

| Value | What it means |
| --- | --- |
| A string | The text that names the element. There is no default and no fixed list of values |

The specification adds two things.

1. If the label text is already visible on the screen, authors should name the element from it with `aria-labelledby` and not repeat it in `aria-label`.

2. Where an element has both, `aria-labelledby` wins.

## Test examples

A string has no list of values to cover. What matters is the two things a label can do, so every test app has the following two examples:

1. **An icon with no text** (`aria-label="Search"`): An icon-only button which should announce its name as "Search".

2. **Visible text replaced** (`aria-label="Close"`): A button that shows the letter "X", but should announce its name as "Close".

## Developer guidance

Each framework has its own page, with what to build for each test example, what the screen reader announces, and the rating:

- [UIKit](uikit/README.md): Exact
- [SwiftUI](swiftui/README.md): Exact
- [Android Views](android-views/README.md): Exact
- [Jetpack Compose](jetpack-compose/README.md): Exact
- [React Native](react-native/README.md): Exact
- [Flutter](flutter/README.md): Exact

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](tests.md), and what was announced in each place is in its results file.

The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Web, macOS, Safari, VoiceOver | [web/results/web.md](web/results/web.md) | 22 Nov 2026 |
| iOS, SwiftUI, VoiceOver | [swiftui/results/swiftui.md](swiftui/results/swiftui.md) | 22 Nov 2026 |
| iOS, UIKit, VoiceOver | [uikit/results/uikit.md](uikit/results/uikit.md) | 22 Nov 2026 |
| iOS, React Native, VoiceOver | [react-native/results/react-native-ios.md](react-native/results/react-native-ios.md) | 22 Nov 2026 |
| iOS, Flutter, VoiceOver | [flutter/results/flutter-ios.md](flutter/results/flutter-ios.md) | 22 Nov 2026 |
| Android, Jetpack Compose, TalkBack | [jetpack-compose/results/jetpack-compose.md](jetpack-compose/results/jetpack-compose.md) | 22 Nov 2026 |
| Android, Android Views, TalkBack | [android-views/results/android-views.md](android-views/results/android-views.md) | 22 Nov 2026 |
| Android, React Native, TalkBack | [react-native/results/react-native-android.md](react-native/results/react-native-android.md) | 22 Nov 2026 |
| Android, Flutter, TalkBack | [flutter/results/flutter-android.md](flutter/results/flutter-android.md) | 22 Nov 2026 |

Source: [Appt accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label).

Back to [all attributes](../README.md).
