---
rating: Similar
---
Compose has no expanded state. A button that offers the expand or collapse action is announced as collapsed or expanded when it is reached, but nothing is announced at the moment it changes.

In the button's `semantics`, give it the `expand` action while it is collapsed, and the `collapse` action while it is expanded. This is Compose 1.8.3, the version in the test app.

## Collapsed or expanded

TalkBack announces "Collapsed, delivery options, button, double tap to activate, actions available use tap with three fingers to view". After a double tap it announces nothing. The new state is heard only when focus comes back to it: "Expanded, delivery options, button, double tap to activate, actions available use tap with three fingers to view". The text it shows, "Standard delivery takes 3 to 5 working days", is reached next to it.

{{ do }}

## Not set

TalkBack announces "Contact us, button, double tap to activate", with nothing about being expanded or collapsed. A double tap announces nothing.

Leave the state unset only when the button does not show or hide anything. If it does, it needs a state. See "Don't: leave the state off".

{{ do }}

## Don't: leave the state off

Do not show or hide content without giving the button the expand and collapse actions. When tested in November 2026, TalkBack announced only "Returns policy, button, double tap to activate", and a double tap announced nothing, whether the text was shown or hidden. The user is never told that there is more to read.

{{ dont }}

## Docs

- [Jetpack Compose: expand and collapse](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)
- [Jetpack Compose: SemanticsActions](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/SemanticsActions)
