# `aria-hidden` in UIKit

**On the web:** Removes an element, and all of its children from the accessibility tree, so nothing is announced.

This page is the UIKit part of the [`aria-hidden` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the UIKit test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Set `accessibilityElementsHidden` on the element. It hides the element and everything inside it. An image (`UIImageView`) is not read at all unless it is made an accessibility element, so every star here is one, with a name.

## Hidden image

VoiceOver announces "Featured item". Touching the star announces nothing.

Do:
```swift
let star = UIImageView(image: UIImage(systemName: "star.fill"))
star.isAccessibilityElement = true
star.accessibilityLabel = "Star"
star.accessibilityElementsHidden = true
```

## Hidden text

VoiceOver announces "Featured item". Touching "New" announces nothing.

Do:
```swift
let new = UILabel()
new.text = "New"
new.accessibilityElementsHidden = true
```

## Hidden with everything inside it

VoiceOver announces "Featured item". Touching the star or "New" announces nothing.

Do:
```swift
let badge = UIStackView(arrangedSubviews: [star, new])
badge.accessibilityElementsHidden = true
```

## Set to not hidden

VoiceOver announces "Star, image", then "Featured item". Touching the star announces "Star, image".

Do:
```swift
let star = UIImageView(image: UIImage(systemName: "star.fill"))
star.isAccessibilityElement = true
star.accessibilityLabel = "Star"
star.accessibilityElementsHidden = false
```

## Not set

VoiceOver announces "Star, image", then "Featured item", the same as when set to not hidden. Touching the star announces "Star, image".

If an image is truly decorative, do not make it an accessibility element with an `accessibilityLabel` without hiding it. It is then read, as heard above.

Don't:
```swift
let star = UIImageView(image: UIImage(systemName: "star.fill"))
star.isAccessibilityElement = true
star.accessibilityLabel = "Star"
```

## Not set, with no name

A star with no name and nothing set. VoiceOver announces only "Featured item", and touching the star announces nothing. An image in UIKit is silent until it is made an accessibility element, so a decorative image needs nothing doing to it.

Do:
```swift
let star = UIImageView(image: UIImage(systemName: "star.fill"))
```

## Don't: hide a control

Do not hide a control, as VoiceOver cannot reach it at all, so all of its functionality is lost for VoiceOver users. When tested in November 2026, VoiceOver announced only "Featured item", and touching the "Save" button announced nothing.

Don't:
```swift
let save = UIButton(type: .system)
save.setTitle("Save", for: .normal)
save.accessibilityElementsHidden = true
```

## Docs

- [UIKit: accessibilityElementsHidden](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityelementshidden)
- [UIKit: isAccessibilityElement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/isaccessibilityelement)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, UIKit, VoiceOver | [results/uikit.md](results/uikit.md) | 23 Nov 2026 |

Back to [`aria-hidden`](../README.md).
