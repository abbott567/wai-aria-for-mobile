# `aria-hidden`

## Why

Decorative or redundant elements can create noise for screen reader users. For example, an icon beside written text which already explains what the icon represents. Hiding decorative or repetitive information improves the user experience for non-sighted users.

## Overview

**On the web:** Removes an element, and all of its children from the accessibility tree, so nothing is announced.

**On mobile:** Behaviour can be replicated exactly on every framework. However, Jetpack Compose needs a different implementation depending on whether you want to just hide one element or to also include it's children.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [Exact](uikit/README.md) | [Exact](swiftui/README.md) | [Exact](android-views/README.md) | [Exact](jetpack-compose/README.md) | [Exact](react-native/README.md) | [Exact](flutter/README.md) |

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-hidden), which gives three values. The descriptions are the specification's own words.

| Value | What it means |
| --- | --- |
| `true` | "The element is hidden from the accessibility API." |
| `false` | "The element is exposed to the accessibility API as if it was rendered." |
| `undefined` (the default) | "The element's hidden state is determined by the user agent based on whether it is rendered." |

The specification adds three things.

1. An element is hidden if it, or any of the elements it sits inside, has `aria-hidden` set to `true`.

2. `aria-hidden="false"` "is known to work inconsistently in browsers".

3. Authors who hide visible content "MUST ensure that identical or equivalent meaning and functionality is exposed to assistive technologies".

[ARIA in HTML](https://www.w3.org/TR/html-aria/#docconformance-attr) adds one more: authors may use `aria-hidden` on any element "with the exception of focusable elements and the body element".

## Test examples

Every test app has an example for the values `true`, `false` and not set. Each one sits beside the text "Featured item". Every star apart from the one in example 6 has the name "Star", so it would be read if nothing hid it.

1. **Hidden image** (`aria-hidden="true"`): A star, which is hidden. Only "Featured item" should be announced.

2. **Hidden text** (`aria-hidden="true"`): The word "New", which is hidden. Only "Featured item" should be announced.

3. **Hidden with everything inside it** (`aria-hidden="true"`, on a group): A star and the word "New", hidden together. Only "Featured item" should be announced.

4. **Set to not hidden** (`aria-hidden="false"`): A star, set to not hidden. It should be announced the same as in example 5.

5. **Not set** (the default): A star, with nothing set.

6. **Not set, with no name** (the default): A star with no name and nothing set, like an image with no `alt` on the web. Whether it is read shows whether a decorative image needs hiding at all.

Every app also shows a mistake, under the caption "Don't: hide a control": a "Save" button that is hidden, so that what goes wrong can be heard. The Jetpack Compose app shows one more, under "Don't: hide a group with hideFromAccessibility".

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
| Web, macOS, Safari, VoiceOver | [web/results/web.md](web/results/web.md) | 23 Nov 2026 |
| iOS, SwiftUI, VoiceOver | [swiftui/results/swiftui.md](swiftui/results/swiftui.md) | 23 Nov 2026 |
| iOS, UIKit, VoiceOver | [uikit/results/uikit.md](uikit/results/uikit.md) | 23 Nov 2026 |
| iOS, React Native, VoiceOver | [react-native/results/react-native-ios.md](react-native/results/react-native-ios.md) | 23 Nov 2026 |
| iOS, Flutter, VoiceOver | [flutter/results/flutter-ios.md](flutter/results/flutter-ios.md) | 23 Nov 2026 |
| Android, Jetpack Compose, TalkBack | [jetpack-compose/results/jetpack-compose.md](jetpack-compose/results/jetpack-compose.md) | 23 Nov 2026 |
| Android, Android Views, TalkBack | [android-views/results/android-views.md](android-views/results/android-views.md) | 23 Nov 2026 |
| Android, React Native, TalkBack | [react-native/results/react-native-android.md](react-native/results/react-native-android.md) | 23 Nov 2026 |
| Android, Flutter, TalkBack | [flutter/results/flutter-android.md](flutter/results/flutter-android.md) | 23 Nov 2026 |

The results from 21 November 2026, for the hidden star the apps showed then, are in the repository's history.

Source: [Appt accessibility-focusable](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-focusable).

Back to [all attributes](../README.md).
