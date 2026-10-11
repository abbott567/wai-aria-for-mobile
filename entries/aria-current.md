# `aria-current`

The current item in a set. Selection stands in; the kind of current is lost.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | Partial | **Partial** |

## What the tests show

The web says "current page link Home". Everything native drops to selection: "selected, Home, Link" on iOS, "Selected, Home, button" and "Not selected, Orders, button" on Compose. The token (page, step, date) has no home anywhere.

## Screen reader output

Verbatim from the saved runs, section 10 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 10. aria-current
Navigation where Home is the current page.
Site navigation
current page link Home
link Orders
link Account
end of Site navigation
end of 10. aria-current region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
10. aria-current, Heading.
is Selected trait on the current page link
selected, Home, Link
Orders, Link
Account, Link
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
10. aria-current. Heading
selected on the current page
Selected. Home. Button
Not selected. Orders. Button
Not selected. Account. Button
```

## UIKit

**Rating: Partial.** Use the `.selected` trait on the current item; for anything that is not a selection, say it in the value.

API: `.selected` trait for the current tab or page; otherwise value text (state / value)

## SwiftUI

**Rating: Partial.** Add `.isSelected` to the current item.

API: `.isSelected` trait or value (state / value)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "selected, Home, Link", then "Orders, Link", "Account, Link"

## Android Views

**Rating: Partial.** Set `isSelected`.

API: `isSelected` (state)

## Jetpack Compose

**Rating: Partial.** Use `semantics { selected = true }` with a role; TalkBack then also says "not selected" on the others.

API: `semantics { selected }` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Selected, Home, button", "Not selected, Orders, button" for `semantics { role = Role.Button; selected }`; a selected button is told apart from the others, but nothing says page

## React Native

**Rating: Partial.** Use `accessibilityState={{ selected }}`.

API: `accessibilityState={{ selected }}` (state)

## Flutter

**Rating: Partial.** Set `selected:`.

API: `Semantics(selected:)` (state)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "current page link Home", then "link Orders", "link Account", inside "Site navigation"

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
