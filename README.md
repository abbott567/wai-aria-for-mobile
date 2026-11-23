# ARIA to native mobile

> For every ARIA attribute, and each value it can take, tell a developer exactly what to build on their mobile platform to get the same behaviour, and show what the screen reader then says.

## What it covers

Four attributes, each tested by hand on an iPhone, a Pixel and a Mac:

| Attribute | Finished |
| --- | --- |
| [`aria-label`](attributes/aria-label/README.md) | 22 November 2026 |
| [`aria-labelledby`](attributes/aria-labelledby/README.md) | 23 November 2026 |
| [`aria-hidden`](attributes/aria-hidden/README.md) | 23 November 2026 |
| [`aria-checked`](attributes/aria-checked/README.md) | 23 November 2026 |

Six frameworks: **UIKit** and **SwiftUI** on iOS, **Android Views** and **Jetpack Compose** on Android, and **React Native** and **Flutter** on both.

Roles are not covered yet. [attributes/README.md](attributes/README.md) shows where all 48 ARIA attributes stand, and [TODO.md](TODO.md) what is left to do. The guide was reset on 21 November 2026, after its 44 earlier pages turned up faults when tested properly by hand.

## How to use it

1. **Open the attribute's page.** It says what the attribute does on the web, lists every value it can take, and rates each framework.
2. **Open your framework's page.** It starts with the rating. Then, for each example, it gives what the screen reader says and the code to use ("Do"). A "Don't" is a mistake that was heard to go wrong. The test results at the end show exactly what the screen reader said, test by test.
3. **To see one framework across every attribute,** read down its column in [attributes/README.md](attributes/README.md).

Every "Do" is code from a test app, and every announcement is quoted from a test result.

## The four ratings

Each rating answers one question: can the web behaviour be asked for here?

| Rating | What it means |
| --- | --- |
| **Exact** | There is a dedicated API, and the user hears what a web screen reader user would hear. |
| **Similar** | It can be done, but it sounds different from the web. The state is spoken as a value or offered as an action instead of announced as a state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum. |
| **Workaround** | There is no API. The meaning can be carried another way, such as in the label, the hint or the reading order, and it sounds different from the web. |
| **None** | Nothing carries it. Ask for the meaning to be in the visible text or the label instead. |

React Native and Flutter have one rating each, set by the phone that does worse. People choose them to ship one codebase to both phones. The page says how the two phones differ.

## What is in this repo

```
README.md          this page
CONTRIBUTING.md    how the guide is made: the rules, what "done" means, and how results are written
TODO.md            what is left to do
attributes/
  README.md        every rating at a glance, and where each ARIA attribute stands
  <attribute>/
    README.md      the attribute's page
    tests.md       the tests, the same for every framework
    <framework>/   the framework's page, and its test results
    web/           the results from the Mac, the web baseline
apps/              a test app for each framework, and the web page with the same examples
```

The framework folders are `uikit`, `swiftui`, `android-views`, `jetpack-compose`, `react-native` and `flutter`, with the same names in `apps/`.
