---
rating: Similar
---
There is no API to give a button of your own an expanded state. SwiftUI's `DisclosureGroup` announces the state when it is reached and when it changes, but VoiceOver also calls it a heading, which a button on the web is not.

Use a `DisclosureGroup` for content that is shown and hidden.

## Collapsed or expanded

VoiceOver announces "Delivery options, button, heading, collapsed, double tap to expand". After a double tap it announces "Delivery options, heading, expanded", and after another, "Delivery options, heading, collapsed". Coming back to it while it is expanded, VoiceOver announces "Delivery options, button, heading, expanded, double tap to collapse", and the text it shows, "Standard delivery takes 3 to 5 working days", is reached next to it.

{{ do }}

## Not set

VoiceOver announces "Contact us, button", with nothing about being expanded or collapsed. A double tap announces "Contact us".

Leave the state unset only when the button does not show or hide anything. If it does, it needs a state. See "Don't: leave the state off".

{{ do }}

## Don't: leave the state off

Do not show or hide content with a button of your own. When tested in November 2026, VoiceOver announced only "Returns policy, button", and a double tap announced "Returns policy", whether the text was shown or hidden. The user is never told that there is more to read.

{{ dont }}

## Docs

- [SwiftUI: DisclosureGroup](https://developer.apple.com/documentation/swiftui/disclosuregroup)
