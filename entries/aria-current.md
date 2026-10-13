# `aria-current`

**On the web:** Marks the current item in a set, such as the current page in navigation, with a word for what kind of current it is.

A web screen reader said: "current page link Home"

**In short:** The current item in a set. Selection stands in; the kind of current is lost.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Mark it selected.** Add the `.selected` trait to the current item. VoiceOver reads "selected, Home, link". The kind of current (page, step, date) is not expressible; if it matters, add it to the label, for example "Home, current page".

Docs: [UIAccessibilityTraits.selected](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/selected)

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Mark it selected.** Add `.accessibilityAddTraits(.isSelected)` to the current item, and the kind of current to the label if it matters.

Docs: [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isSelected](https://developer.apple.com/documentation/swiftui/accessibilitytraits/isselected)

What the user hears with VoiceOver: "selected, Home, Link"

### Android

#### Android Views

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Mark it selected.** Set `isSelected = true` on the current item. TalkBack reads "selected"; add the kind of current to the content description if it matters.

Docs: [View.setSelected](https://developer.android.com/reference/android/view/View#setSelected(boolean))

#### Jetpack Compose

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Mark it selected.** Add `Modifier.semantics { selected = true }` with a role on the current item. TalkBack reads "Selected, Home" and "Not selected" on the others.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Selected, Home, button"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Mark it selected.** Add `accessibilityState={{ selected: true }}` to the current item.

Docs: [accessibilityState](https://reactnative.dev/docs/accessibility#accessibilitystate)

### Flutter

#### Flutter

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Mark it selected.** Pass `selected: true` to the current item's `Semantics`.

Docs: [SemanticsProperties.selected](https://api.flutter.dev/flutter/semantics/SemanticsProperties/selected.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## Why

The web says "current page link Home". Everything native drops to selection: "selected, Home, Link" on iOS, "Selected, Home, button" and "Not selected, Orders, button" on Compose. The token (page, step, date) has no home anywhere.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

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
selected, Home, Link
Orders, Link
Account, Link
selected, Home (UlKit), Link
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
10. aria-current. Heading
Selected. Home. Button
Not selected. Orders. Button
Not selected. Account. Button
(hint) Double-tap to activate.
selected. INBOX (VIEWS). Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "selected, Home (UIKit), Link" for `.link` and `.selected` traits
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "selected, Home, Link", then "Orders, Link", "Account, Link"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Selected, Home, button", "Not selected, Orders, button" for `semantics { role = Role.Button; selected }`; a selected button is told apart from the others, but nothing says page
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "current page link Home", then "link Orders", "link Account", inside "Site navigation"

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
