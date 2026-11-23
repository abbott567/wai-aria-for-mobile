# `aria-hidden` in SwiftUI

**On the web:** Removes an element, and all of its children from the accessibility tree, so nothing is announced.

This page is the SwiftUI part of the [`aria-hidden` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the SwiftUI test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Add `.accessibilityHidden()` to the element, with an arg of `true` or `false`.

## Hidden image

VoiceOver announces "Featured item". Touching the star announces "Featured item" too, as VoiceOver focuses the whole element. The star itself is never announced.

Do:
```swift
Image(systemName: "star.fill")
    .accessibilityLabel("Star")
    .accessibilityHidden(true)
```

## Hidden text

VoiceOver announces "Featured item". Touching "New" announces "Featured item" too, as VoiceOver focuses the whole element. The text which reads "New" is never announced.

Do:
```swift
Text("New")
    .accessibilityHidden(true)
```

## Hidden with everything inside it

VoiceOver announces "Featured item". Touching the star announces "Featured item" too, as VoiceOver focuses the whole element. The star itself is never announced.

Do:
```swift
HStack {
    Image(systemName: "star.fill")
        .accessibilityLabel("Star")
    Text("New")
}
.accessibilityHidden(true)
```

## Set to not hidden

VoiceOver announces "Star, image", then "Featured item". Touching the star announces "Star, image" as VoiceOver focuses it as its own element.

Do:
```swift
Image(systemName: "star.fill")
    .accessibilityLabel("Star")
    .accessibilityHidden(false)
```

## Not set

VoiceOver announces "Star, image", then "Featured item", the same as when set to not hidden. Touching the star announces nothing: it can be reached by swiping, but not by touch. Setting `.accessibilityHidden(false)`, as in "Set to not hidden", made the star reachable by touch as well.

Do:
```swift
Image(systemName: "star.fill")
    .accessibilityLabel("Star")
```

## Not set, with no name

A star with no name and nothing set. VoiceOver announces "Favourite, image", then "Featured item". SwiftUI reads an icon with no name, using a name of its own for the icon, so a decorative image needs hiding, as on the web. Touching the star announced nothing.

Do not leave a decorative image like this. Hide it, as in "Hidden image".

Don't:
```swift
Image(systemName: "star.fill")
```

## Don't: hide a control

Do not hide a control, as VoiceOver cannot reach it at all, and all of its functionality is lost for VoiceOver users. When tested in November 2026, VoiceOver announced only "Featured item", and the "Save" button could not be reached by swiping or by touch.

Don't:
```swift
Button("Save") { }
    .accessibilityHidden(true)
```

## Docs

- [SwiftUI: accessibilityHidden](https://developer.apple.com/documentation/swiftui/view/accessibilityhidden(_:))

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, SwiftUI, VoiceOver | [results/swiftui.md](results/swiftui.md) | 23 Nov 2026 |

Back to [`aria-hidden`](../README.md).
