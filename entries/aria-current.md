# `aria-current`

**On the web:** Marks the current item in a set, such as the current page in navigation, with a word for what kind of current it is.

A web screen reader said: "current page link Home"

**In short:** The current item in a set. Selection stands in; the kind of current is lost.

## What to ask for

### iOS

- **UIKit: Yes, with a difference.** Use the `.selected` trait on the current item; for anything that is not a selection, say it in the value. API: `.selected` trait for the current tab or page; otherwise value text.
- **SwiftUI: Yes, with a difference.** Add `.isSelected` to the current item. API: `.isSelected` trait or value.

What the user hears with VoiceOver: "selected, Home, Link"

### Android

- **Android Views: Yes, with a difference.** Set `isSelected`. API: `isSelected`.
- **Jetpack Compose: Yes, with a difference.** Use `semantics { selected = true }` with a role; TalkBack then also says "not selected" on the others. API: `semantics { selected }`.

What the user hears with TalkBack: "Selected, Home, button"

### React Native

- **React Native: Yes, with a difference.** Use `accessibilityState={{ selected }}`. API: `accessibilityState={{ selected }}`.

### Flutter

- **Flutter: Yes, with a difference.** Set `selected:`. API: `Semantics(selected:)`.

## Why

The web says "current page link Home". Everything native drops to selection: "selected, Home, Link" on iOS, "Selected, Home, button" and "Not selected, Orders, button" on Compose. The token (page, step, date) has no home anywhere.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | Partial | **Partial** |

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

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "selected, Home, Link", then "Orders, Link", "Account, Link"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Selected, Home, button", "Not selected, Orders, button" for `semantics { role = Role.Button; selected }`; a selected button is told apart from the others, but nothing says page
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "current page link Home", then "link Orders", "link Account", inside "Site navigation"

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
