# `aria-expanded` in UIKit

**On the web:** A control which shows and hides additional content announces whether it is expanded or collapsed. It announces when targeted and on a state change.

This page is the UIKit part of the [`aria-expanded` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the UIKit test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and VoiceOver announces the state when the button is reached and when it changes, as on the web. It needs iOS 18 or later.

Set `accessibilityExpandedStatus` to `.collapsed` or `.expanded`, changing it whenever the content is shown or hidden.

## Collapsed or expanded

VoiceOver announces "Delivery options, button, collapsed, double tap to expand". After a double tap it announces "Delivery options, expanded", and after another, "Delivery options, collapsed". Coming back to it while it is expanded, VoiceOver announces "Delivery options, button, expanded, double tap to collapse", and the text it shows, "Standard delivery takes 3 to 5 working days", is reached next to it.

Do:
```swift
let details = UILabel()
details.text = "Standard delivery takes 3 to 5 working days."
details.isHidden = true

let delivery = UIButton(type: .system)
delivery.setTitle("Delivery options", for: .normal)
if #available(iOS 18, *) { delivery.accessibilityExpandedStatus = .collapsed }
delivery.addAction(UIAction { _ in
    details.isHidden.toggle()
    if #available(iOS 18, *) { delivery.accessibilityExpandedStatus = details.isHidden ? .collapsed : .expanded }
}, for: .touchUpInside)
```

iOS 17 and earlier have no expanded status. That has not been tested.

## Not set

VoiceOver announces "Contact us, button", with nothing about being expanded or collapsed. A double tap announces "Contact us".

Leave the state unset only when the button does not show or hide anything. If it does, it needs a state. See "Don't: leave the state off".

Do:
```swift
let contact = UIButton(type: .system)
contact.setTitle("Contact us", for: .normal)
```

## Don't: leave the state off

Do not show or hide content without giving the button a state. When tested in November 2026, VoiceOver announced only "Returns policy, button", and a double tap announced "Returns policy", whether the text was shown or hidden. The user is never told that there is more to read.

Don't:
```swift
let returns = UIButton(type: .system)
returns.setTitle("Returns policy", for: .normal)
returns.setImage(UIImage(systemName: "chevron.right"), for: .normal)
returns.addAction(UIAction { _ in policy.isHidden.toggle() }, for: .touchUpInside)
```

## Docs

- [UIKit: accessibilityExpandedStatus](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityexpandedstatus)
- [UIKit: UIAccessibility.ExpandedStatus](https://developer.apple.com/documentation/uikit/uiaccessibility/expandedstatus)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, UIKit, VoiceOver | [results/uikit.md](results/uikit.md) | 23 Nov 2026 |

Back to [`aria-expanded`](../README.md).
