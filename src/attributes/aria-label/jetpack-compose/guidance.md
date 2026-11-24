---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web. It takes more care than the other frameworks, because the two examples need two different calls.

## An icon with no text

If the control is an `Icon` or `Image`, pass `contentDescription = "Search"` to it and leave no text child. There is nothing to clear, so TalkBack reads only the description and the role.

TalkBack announces "Search, button, double tap to activate".

{{ do }}

## Visible text replaced

Put `Modifier.clearAndSetSemantics { contentDescription = "Close" }` on the text inside the button. It clears the text's own name and sets the new one, so that TalkBack announces only the new name and the button's role.

TalkBack announces "Close, button, double tap to activate". The "X" is not read.

{{ do }}

## Don't: the ordinary semantics modifier

Do not set `contentDescription` through the ordinary `semantics` modifier on a button with text inside it. It adds the description to the text rather than replacing it, so both are read. When tested on 22 November 2026, TalkBack announced "Close, capital x, button, double tap to activate".

{{ dont }}

## Don't: clear the button's own semantics

Do not add `clearAndSetSemantics` to the button itself, because it also clears the button's role and its tap action. TalkBack then stops announcing "double tap to activate". When tested on 20 November 2026, on a "Search" button built this way, TalkBack announced "Search, button" and nothing more. The current app does not show this.

Don't:
```kotlin
IconButton(
    onClick = { },
    modifier = Modifier.clearAndSetSemantics { contentDescription = "Close"; role = Role.Button }
) {
    Text("X")
}
```

## Docs

- [Jetpack Compose: Icon](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)
- [Jetpack Compose: Image](https://developer.android.com/reference/kotlin/androidx/compose/foundation/package-summary)
- [Jetpack Compose: contentDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)
- [Jetpack Compose: clearAndSetSemantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)
