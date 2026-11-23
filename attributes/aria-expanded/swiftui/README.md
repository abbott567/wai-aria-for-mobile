# `aria-expanded` in SwiftUI

**On the web:** A control which shows and hides additional content announces whether it is expanded or collapsed. It announces when targeted and on a state change.

This page is the SwiftUI part of the [`aria-expanded` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the SwiftUI test app. What a screen reader announces is quoted from the [test results](#test-results).

**Similar**: There is no API to give a button of your own an expanded state. SwiftUI's `DisclosureGroup` announces the state when it is reached and when it changes, but VoiceOver also calls it a heading, which a button on the web is not.

Use a `DisclosureGroup` for content that is shown and hidden.

## Collapsed or expanded

VoiceOver announces "Delivery options, button, heading, collapsed, double tap to expand". After a double tap it announces "Delivery options, heading, expanded", and after another, "Delivery options, heading, collapsed". Coming back to it while it is expanded, VoiceOver announces "Delivery options, button, heading, expanded, double tap to collapse", and the text it shows, "Standard delivery takes 3 to 5 working days", is reached next to it.

Do:
```swift
@State private var delivery = false

DisclosureGroup("Delivery options", isExpanded: $delivery) {
    Text("Standard delivery takes 3 to 5 working days.")
}
```

## Not set

VoiceOver announces "Contact us, button", with nothing about being expanded or collapsed. A double tap announces "Contact us".

Leave the state unset only when the button does not show or hide anything. If it does, it needs a state. See "Don't: leave the state off".

Do:
```swift
Button("Contact us") { }
```

## Don't: leave the state off

Do not show or hide content with a button of your own. When tested in November 2026, VoiceOver announced only "Returns policy, button", and a double tap announced "Returns policy", whether the text was shown or hidden. The user is never told that there is more to read.

Don't:
```swift
Button { returns.toggle() } label: {
    Label("Returns policy", systemImage: returns ? "chevron.down" : "chevron.right")
}
if returns { Text("You can return an item within 30 days.") }
```

## Docs

- [SwiftUI: DisclosureGroup](https://developer.apple.com/documentation/swiftui/disclosuregroup)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| iOS, SwiftUI, VoiceOver | [results/swiftui.md](results/swiftui.md) | 23 Nov 2026 |

Back to [`aria-expanded`](../README.md).
