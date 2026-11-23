# `aria-checked`

## Why

A checkbox should programmatically convey when its state is checked, unchecked or indeterminate. If it does not, it is completely unusable for non-sighted people. Its state has to be announced when they target it, and again when changing it.

## Overview

**On the web:** The checked, unchecked or mixed state of a checkbox-like control, announced on focus and on change.

**On mobile:** Android can match the web. On iOS, UIKit, SwiftUI and Flutter announce a checkbox as a switch button. React Native announces a checkbox on both phones, but says nothing on Android at the moment it changes.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [Similar](uikit/README.md) | [Similar](swiftui/README.md) | [Exact](android-views/README.md) | [Exact](jetpack-compose/README.md) | [Similar](react-native/README.md) | [Similar](flutter/README.md) |

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-checked), which gives four values. The descriptions are the specification's own words.

| Value | What it means |
| --- | --- |
| `true` | "The element is checked." |
| `false` | "The element supports being checked but is not currently checked." |
| `mixed` | "Indicates a mixed mode value for a tri-state checkbox or menuitemcheckbox." |
| `undefined` (the default) | "The element does not support being checked." |

The specification adds one thing.

1. `mixed` is not supported on radio buttons, menu item radios or switches, where it is to be treated as `false`.

## Test examples

Every test app has an example for the values `true`, `false`, `mixed` and not set.

1. **Checked or unchecked** (`aria-checked="true"` and `aria-checked="false"`): "Agree to terms", a checkbox that starts checked. Each press unchecks or checks it. Its state should be announced when it is reached, and again each time it changes.

2. **Indeterminate** (`aria-checked="mixed"`): "Select all", a checkbox that starts in an indeterminate state, and should be announced as such, for example "mixed" or "partially ticked". Activating it should check it, and after that it just toggles between checked and unchecked states.

3. **Not set** (the default): "Read the terms", a plain button that cannot be checked. It should be announced as a button, with nothing about being checked. Leaving the state unset is right only for an element like this, with no visible checked or unchecked state.

Every app also shows a mistake, under the caption "Don't: leave the state off". This is "Remember me", a checkbox with a rendered checkmark, but no state is conveyed to the screen reader.

## Developer guidance

Each framework has its own page, with what to build for each test example, what the screen reader announces, and the rating:

- [UIKit](uikit/README.md): Similar
- [SwiftUI](swiftui/README.md): Similar
- [Android Views](android-views/README.md): Exact
- [Jetpack Compose](jetpack-compose/README.md): Exact
- [React Native](react-native/README.md): Similar
- [Flutter](flutter/README.md): Similar

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](tests.md), and what was announced in each place is in its results file.

The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Web, macOS, Safari, VoiceOver | [web/results/web.md](web/results/web.md) | 23 Nov 2026 |
| iOS, SwiftUI, VoiceOver | [swiftui/results/swiftui.md](swiftui/results/swiftui.md) | 23 Nov 2026 |
| iOS, UIKit, VoiceOver | [uikit/results/uikit.md](uikit/results/uikit.md) | 23 Nov 2026 |
| iOS, React Native, VoiceOver | [react-native/results/react-native-ios.md](react-native/results/react-native-ios.md) | 23 Nov 2026 |
| iOS, Flutter, VoiceOver | [flutter/results/flutter-ios.md](flutter/results/flutter-ios.md) | 23 Nov 2026 |
| Android, Jetpack Compose, TalkBack | [jetpack-compose/results/jetpack-compose.md](jetpack-compose/results/jetpack-compose.md) | 23 Nov 2026 |
| Android, Android Views, TalkBack | [android-views/results/android-views.md](android-views/results/android-views.md) | 23 Nov 2026 |
| Android, React Native, TalkBack | [react-native/results/react-native-android.md](react-native/results/react-native-android.md) | 23 Nov 2026 |
| Android, Flutter, TalkBack | [flutter/results/flutter-android.md](flutter/results/flutter-android.md) | 23 Nov 2026 |

The results from 21 November 2026, for the examples the apps showed then, are in the repository's history.

Source: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state).

Back to [all attributes](../README.md).
