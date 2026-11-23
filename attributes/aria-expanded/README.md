# `aria-expanded`

## Why

A control that shows or hides content should say whether the section containing the content is currently expanded or collapsed. If it does not, a person who cannot see cannot understand there is addititional content to see, or when it's actually being shown. Its state has to be announced when they reach it, and when it changes.

## Overview

**On the web:** A control which shows and hides additional content announces whether it is expanded or collapsed. It announces when targeted and on a state change.

**On mobile:** UIKit, from iOS 18, and Android Views, from Android 16, match the web. SwiftUI's `DisclosureGroup` announces the state, but VoiceOver also calls it a heading. Jetpack Compose, and React Native on Android, announce the state when the button is reached but not when it changes. On iOS, React Native and Flutter need the state written into the label.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [Exact](uikit/README.md) | [Similar](swiftui/README.md) | [Exact](android-views/README.md) | [Similar](jetpack-compose/README.md) | [Workaround](react-native/README.md) | [Workaround](flutter/README.md) |

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-expanded), which gives three values. The descriptions are the specification's own words.

| Value | What it means |
| --- | --- |
| `true` | "The grouping element this element owns or controls is expanded." |
| `false` | "The grouping element this element owns or controls is collapsed." |
| `undefined` (the default) | "The element does not own or control a grouping element that is expandable." |

The specification adds two things.

1. It goes on a focusable, interactive element that shows or hides content in another element, such as a button that shows or hides a section of the page, or a tree item with a branch.

2. If the content it shows or hides is not inside the element, the element should point to it with `aria-controls`.

It can be used on 12 roles: `application`, `button`, `checkbox`, `combobox`, `gridcell`, `link`, `listbox`, `menuitem`, `row`, `rowheader`, `tab` and `treeitem`.

## Test examples

Every test app has an example for the values `true`, `false` and not set. Each is a button, the most common use. The other roles it can go on are tested with those roles. `aria-controls` is left off in these tests.

1. **Collapsed or expanded** (`aria-expanded="false"` and `aria-expanded="true"`): "Delivery options", a button that starts collapsed. Each press shows or hides "Standard delivery takes 3 to 5 working days." just below it. Its state should be announced when it is reached, and again each time it changes.

2. **Not set** (the default): "Contact us", a plain button that shows or hides nothing. It should be announced as a button, with nothing about being expanded or collapsed.

Every app also shows a mistake, under the caption "Don't: leave the state off". This is "Returns policy", a button with an arrow that turns as it shows or hides "You can return an item within 30 days.", but no state is given to the screen reader.

## Developer guidance

Each framework has its own page, with what to build for each test example, what the screen reader announces, and the rating:

- [UIKit](uikit/README.md): Exact
- [SwiftUI](swiftui/README.md): Similar
- [Android Views](android-views/README.md): Exact
- [Jetpack Compose](jetpack-compose/README.md): Similar
- [React Native](react-native/README.md): Workaround
- [Flutter](flutter/README.md): Workaround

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

Back to [all attributes](../README.md).
