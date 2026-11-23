# `aria-label` in UIKit

**On the web:** Gives an element an accessible name that replaces its content. The name is announced by screen readers and used for "say what you see" features when using voice recognition.

This page is the UIKit part of the [`aria-label` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the UIKit test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web.

Give the element a descriptive `accessibilityLabel`. VoiceOver will announce the assigned label along with the element's role.

## An icon with no text

VoiceOver announces "Search, button".

Do:
```swift
let search = UIButton(type: .system)
search.setImage(UIImage(systemName: "magnifyingglass"), for: .normal)
search.accessibilityLabel = "Search"
```

## Visible text replaced

VoiceOver announces "Close, button". The "X" is not read.

Do:
```swift
let close = UIButton(type: .system)
close.setTitle("X", for: .normal)
close.accessibilityLabel = "Close"
```

## Docs

- [UIKit: accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, UIKit, VoiceOver | [results/uikit.md](results/uikit.md) | 22 Nov 2026 |

Back to [`aria-label`](../README.md).
