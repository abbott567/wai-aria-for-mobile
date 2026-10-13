# `textbox` / `searchbox`

**On the web:** A text field, or a search field when the purpose is search.

A web screen reader said: "Town edit text; search text field"

**In short:** Text and search fields. Fields everywhere; only iOS and the web distinguish search.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use UITextField.** Use `UITextField` or `UITextView`; VoiceOver reads "text field".

Docs: [UITextField](https://developer.apple.com/documentation/uikit/uitextfield), [UITextView](https://developer.apple.com/documentation/uikit/uitextview)

**Search field.** Use `UISearchBar`, or add the `.searchField` trait; VoiceOver reads "search field".

Docs: [UISearchBar](https://developer.apple.com/documentation/uikit/uisearchbar), [UIAccessibilityTraits.searchField](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/searchfield)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use TextField.** Use `TextField`.

Docs: [TextField](https://developer.apple.com/documentation/swiftui/textfield)

**Search field.** Add `.accessibilityAddTraits(.isSearchField)` or use `.searchable()`; VoiceOver reads "search field".

Docs: [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isSearchField](https://developer.apple.com/documentation/swiftui/accessibilitytraits/issearchfield), [searchable](https://developer.apple.com/documentation/swiftui/view/searchable(text:placement:prompt:))

What the user hears with VoiceOver: "Town, Text field; Search, Search field"

### Android

#### Android Views

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use EditText.** Use `EditText`; TalkBack reads "edit box". There is no search variant, so say "search" in the hint text.

Docs: [EditText](https://developer.android.com/reference/android/widget/EditText)

#### Jetpack Compose

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use TextField.** Use `TextField`; TalkBack reads "edit box". Say "search" in the label for a search field; nothing marks it otherwise.

Docs: [TextField](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

What the user hears with TalkBack: "Edit box, Town; Edit box, Search"

### React Native

#### React Native

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use TextInput.** Use `TextInput`. For a search field set `accessibilityRole="search"`; `role="searchbox"` gets no iOS trait.

Docs: [TextInput](https://reactnative.dev/docs/textinput), [accessibilityRole](https://reactnative.dev/docs/accessibility#accessibilityrole), [role](https://reactnative.dev/docs/accessibility#role)

### Flutter

#### Flutter

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use TextField.** Use `TextField`; say "search" in the label for a search field, since the search input type reaches only the web.

Docs: [TextField](https://api.flutter.dev/flutter/material/TextField-class.html)

## Why

The web says "edit text" and "search text field". iOS said "Text field" and, with the search trait, "Search field". Android said "Edit box" for both; nothing marks a search field in Views or Compose, and Flutter's search input type reaches only the web.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Partial | Partial | Exact | Partial | **Partial** |

## Screen reader output

Verbatim from the saved runs, section 27 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 27. textbox and searchbox
Town
Town edit text
Search
search text field blank
end of 27. textbox and searchbox region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
27. textbox slash searchbox, Heading
Town, Text field, Double-tap to edit.
Search, Search field, Double-tap to edit.
Town (UlKit), Text field, Double-tap to edit.
A11y probe, Heading.
Search (UlKit), Search field, Double-tap to edit.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
27. textbox / searchbox. Heading
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
Edit box. Town
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
Edit box. Search
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
Town (Views). Edit box
Selected. 1 of 2. In list. 2 items
(hint) Double-tap to toggle.
selected. Standard (Views). Radio button. Out of list
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
Search (Views). Edit box
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Search (UIKit), Search field, Double-tap to edit." for a `UISearchBar`
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Town (UIKit), Text field"; "Search (UIKit), Search field"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Town, Text field, Double-tap to edit."; "Search, Search field, Double-tap to edit." for the `.isSearchField` trait
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Town (Views), edit box"
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "Town (Views), edit box" and "Search (Views), edit box"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Edit box, Town" and "Edit box, Search"; nothing marks the search field
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Town edit text"; "search text field blank"

---

Sources and index: [Appt input-label](https://github.com/appt-org/accessibility-code-examples/tree/main/input-label), [Roles](../roles.md)
