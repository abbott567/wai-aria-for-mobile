---
rating: Similar
---
It can be done, but VoiceOver announces a switch button, never a checkbox.

Add `.accessibilityAddTraits(.isToggle)` and set `.accessibilityValue()` to "checked", "unchecked" or "mixed".

## Checked or unchecked

VoiceOver announces "Agree to terms, switch button checked, double tap to toggle setting". After a double tap it announces "Unchecked", and after another, "Checked".

{{ do }}

## Indeterminate

`selectAll` starts as `nil`, which marks it as indeterminate. VoiceOver announces "Select all, switch button mixed, double tap to toggle setting". After a double tap it announces "Checked", and after another, "Unchecked".

{{ do }}

## Not set

VoiceOver announces "Read the terms, button", with nothing about being checked. A double tap announces "Read the terms".

Leave the state unset only when the element has no visible checked or unchecked state, as with a plain button. If it shows a checkmark, it needs a state. See "Don't: leave the state off".

{{ do }}

## Don't: leave the state off

Do not render a checkmark without also providing its state. When tested in November 2026, VoiceOver announced only "Remember me, button", and a double tap announced "Remember me". The user is never told whether it is checked.

{{ dont }}

## Docs

- [SwiftUI: accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:))
- [SwiftUI: AccessibilityTraits.isToggle](https://developer.apple.com/documentation/swiftui/accessibilitytraits/istoggle)
- [SwiftUI: accessibilityValue](https://developer.apple.com/documentation/swiftui/view/accessibilityvalue(_:))
