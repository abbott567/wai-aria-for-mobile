# `aria-labelledby`

## Why

A field or control often has visible text nearby which could act as its name. Assigning the visible text as the name means a screen reader announces it when focusing the element. So, the label people see and the name people hear are the same, and they stay in sync if the visible text changes.

## Overview

**On the web:** Names an element from the text of one or more other elements, such as a visible label beside a field.

**On mobile:** Android Views has a real link between a label and a field, and from Android 16 it can link a field to more than one label. React Native has a link on Android for a single label. In SwiftUI, `LabeledContent` names a field from one label, but not from two. Everywhere else the name has to be written into the field itself.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [Workaround](uikit/README.md) | [Workaround](swiftui/README.md) | [Exact](android-views/README.md) | [Workaround](jetpack-compose/README.md) | [Workaround](react-native/README.md) | [Workaround](flutter/README.md) |

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-labelledby).

| Value | What it means |
| --- | --- |
| A list of one or more ids | The elements whose text names this element. There is no default and no fixed list of values |

The specification adds two things.

1. Where no visible label is possible, authors should use `aria-label` instead.

2. Where an element has both, `aria-labelledby` wins.

## Test examples

The value is a list of one or more ids, so every test app has the following two examples:

1. **Named by one text element** (`aria-labelledby="postcode-label"`): A text field with the visible text "Postcode" beside it, which should announce its name as "Postcode".

2. **Named by two text elements** (`aria-labelledby="amount-label amount-unit"`): A text field with the visible text "Amount" before it and "in pounds" after it, which should announce its name as "Amount in pounds".

The SwiftUI app also shows two mistakes, and the Android Views app one, each under a caption that starts "Don't", so that what goes wrong can be heard.

## Developer guidance

Each framework has its own page, with what to build for each test example, what the screen reader announces, and the rating:

- [UIKit](uikit/README.md): Workaround
- [SwiftUI](swiftui/README.md): Workaround
- [Android Views](android-views/README.md): Exact
- [Jetpack Compose](jetpack-compose/README.md): Workaround
- [React Native](react-native/README.md): Workaround
- [Flutter](flutter/README.md): Workaround

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](tests.md), and what was announced in each place is in its results file.

The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Web, macOS, Safari, VoiceOver | [web/results/web.md](web/results/web.md) | 23 Nov 2026 |
| iOS, SwiftUI, VoiceOver | [swiftui/results/swiftui.md](swiftui/results/swiftui.md) | 22 Nov 2026 |
| iOS, UIKit, VoiceOver | [uikit/results/uikit.md](uikit/results/uikit.md) | 23 Nov 2026 |
| iOS, React Native, VoiceOver | [react-native/results/react-native-ios.md](react-native/results/react-native-ios.md) | 23 Nov 2026 |
| iOS, Flutter, VoiceOver | [flutter/results/flutter-ios.md](flutter/results/flutter-ios.md) | 23 Nov 2026 |
| Android, Jetpack Compose, TalkBack | [jetpack-compose/results/jetpack-compose.md](jetpack-compose/results/jetpack-compose.md) | 23 Nov 2026 |
| Android, Android Views, TalkBack | [android-views/results/android-views.md](android-views/results/android-views.md) | 23 Nov 2026 |
| Android, React Native, TalkBack | [react-native/results/react-native-android.md](react-native/results/react-native-android.md) | 23 Nov 2026 |
| Android, Flutter, TalkBack | [flutter/results/flutter-android.md](flutter/results/flutter-android.md) | 23 Nov 2026 |

Source: [Appt accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label).

Back to [all attributes](../README.md).
