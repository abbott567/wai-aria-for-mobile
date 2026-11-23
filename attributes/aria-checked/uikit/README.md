# `aria-checked` in UIKit

**On the web:** The checked, unchecked or mixed state of a checkbox-like control, announced on focus and on change.

This page is the UIKit part of the [`aria-checked` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the UIKit test app. What a screen reader announces is quoted from the [test results](#test-results).

**Similar**: It can be done, but VoiceOver announces a switch button, never a checkbox.

Add the `.toggleButton` trait and set `accessibilityValue` to "checked", "unchecked" or "mixed", changing it whenever the state changes.

## Checked or unchecked

VoiceOver announces "Agree to terms, switch button checked, double tap to toggle setting". After a double tap it announces "Unchecked", and after another, "Checked".

Do:
```swift
let agree = UIButton(type: .system)
agree.setTitle("Agree to terms", for: .normal)
agree.setImage(UIImage(systemName: "checkmark.square"), for: .normal)
agree.accessibilityTraits = [.toggleButton]
agree.accessibilityValue = "checked"   // "unchecked" once it is unchecked
```

## Indeterminate

VoiceOver announces "Select all, switch button mixed, double tap to toggle setting". After a double tap it announces "Checked", and after another, "Unchecked".

Do:
```swift
let selectAll = UIButton(type: .system)
selectAll.setTitle("Select all", for: .normal)
selectAll.setImage(UIImage(systemName: "minus.square"), for: .normal)
selectAll.accessibilityTraits = [.toggleButton]
selectAll.accessibilityValue = "mixed"   // "checked" or "unchecked" once it is pressed
```

## Not set

VoiceOver announces "Read the terms, button", with nothing about being checked. A double tap announces "Read the terms".

Leave the state unset only when the element has no visible checked or unchecked state, as with a plain button. If it shows a checkmark, it needs a state. See "Don't: leave the state off".

Do:
```swift
let read = UIButton(type: .system)
read.setTitle("Read the terms", for: .normal)
```

## Don't: leave the state off

Do not render a checkbox without giving it a state. When tested in November 2026, VoiceOver announced only "Remember me, button", and a double tap announced "Remember me". The user is never told whether it is checked or unchecked.

Don't:
```swift
let remember = UIButton(type: .system)
remember.setTitle("Remember me", for: .normal)
remember.setImage(UIImage(systemName: "checkmark.square"), for: .normal)
```

## Docs

- [UIKit: UIAccessibilityTraits.toggleButton](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/togglebutton)
- [UIKit: accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, UIKit, VoiceOver | [results/uikit.md](results/uikit.md) | 23 Nov 2026 |

Back to [`aria-checked`](../README.md).
