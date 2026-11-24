---
rating: Exact
---
There is a dedicated API, and VoiceOver announces the state when the button is reached and when it changes, as on the web. It needs iOS 18 or later.

Set `accessibilityExpandedStatus` to `.collapsed` or `.expanded`, changing it whenever the content is shown or hidden.

## Collapsed or expanded

VoiceOver announces "Delivery options, button, collapsed, double tap to expand". After a double tap it announces "Delivery options, expanded", and after another, "Delivery options, collapsed". Coming back to it while it is expanded, VoiceOver announces "Delivery options, button, expanded, double tap to collapse", and the text it shows, "Standard delivery takes 3 to 5 working days", is reached next to it.

{{ do }}

iOS 17 and earlier have no expanded status. That has not been tested.

## Not set

VoiceOver announces "Contact us, button", with nothing about being expanded or collapsed. A double tap announces "Contact us".

Leave the state unset only when the button does not show or hide anything. If it does, it needs a state. See "Don't: leave the state off".

{{ do }}

## Don't: leave the state off

Do not show or hide content without giving the button a state. When tested in November 2026, VoiceOver announced only "Returns policy, button", and a double tap announced "Returns policy", whether the text was shown or hidden. The user is never told that there is more to read.

{{ dont }}

## Docs

- [UIKit: accessibilityExpandedStatus](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityexpandedstatus)
- [UIKit: UIAccessibility.ExpandedStatus](https://developer.apple.com/documentation/uikit/uiaccessibility/expandedstatus)
