# `aria-checked` in SwiftUI

**On the web:** The checked, unchecked or mixed state of a checkbox-like control, announced on focus and on change.

This page is the SwiftUI part of the [`aria-checked` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the SwiftUI test app. What a screen reader announces is quoted from the [test results](#test-results).

**Similar**: It can be done, but VoiceOver announces a switch button, never a checkbox.

Add `.accessibilityAddTraits(.isToggle)` and set `.accessibilityValue()` to "checked", "unchecked" or "mixed".

## Checked or unchecked

VoiceOver announces "Agree to terms, switch button checked, double tap to toggle setting". After a double tap it announces "Unchecked", and after another, "Checked".

Do:
```swift
Button { agreed.toggle() } label: {
    Label("Agree to terms", systemImage: agreed ? "checkmark.square" : "square")
}
.accessibilityAddTraits(.isToggle)
.accessibilityValue(agreed ? "checked" : "unchecked")
```

## Indeterminate

`selectAll` starts as `nil`, which marks it as indeterminate. VoiceOver announces "Select all, switch button mixed, double tap to toggle setting". After a double tap it announces "Checked", and after another, "Unchecked".

Do:
```swift
Button { selectAll = !(selectAll ?? false) } label: {
    Label("Select all", systemImage: selectAll == nil ? "minus.square" : (selectAll! ? "checkmark.square" : "square"))
}
.accessibilityAddTraits(.isToggle)
.accessibilityValue(selectAll == nil ? "mixed" : (selectAll! ? "checked" : "unchecked"))
```

## Not set

VoiceOver announces "Read the terms, button", with nothing about being checked. A double tap announces "Read the terms".

Leave the state unset only when the element has no visible checked or unchecked state, as with a plain button. If it shows a checkmark, it needs a state. See "Don't: leave the state off".

Do:
```swift
Button("Read the terms") { }
```

## Don't: leave the state off

Do not render a checkmark without also providing its state. When tested in November 2026, VoiceOver announced only "Remember me, button", and a double tap announced "Remember me". The user is never told whether it is checked.

Don't:
```swift
Button { remember.toggle() } label: {
    Label("Remember me", systemImage: remember ? "checkmark.square" : "square")
}
```

## Docs

- [SwiftUI: accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:))
- [SwiftUI: AccessibilityTraits.isToggle](https://developer.apple.com/documentation/swiftui/accessibilitytraits/istoggle)
- [SwiftUI: accessibilityValue](https://developer.apple.com/documentation/swiftui/view/accessibilityvalue(_:))

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, SwiftUI, VoiceOver | [results/swiftui.md](results/swiftui.md) | 23 Nov 2026 |

Back to [`aria-checked`](../README.md).
