# `textbox` / `searchbox`

**On the web:** A text field, or a search field when the purpose is search.

A web screen reader said: "Town edit text; search text field"

**In short:** Text and search fields. Fields everywhere; only iOS and the web distinguish search.

## What to ask for

### iOS

- **UIKit: Yes, and it sounds the same.** Use `UITextField`; use `UISearchBar` or the `.searchField` trait for search. API: `UITextField` / `UITextView` announce "text field"; `.searchField` trait for search.
- **SwiftUI: Yes, and it sounds the same.** Use `TextField`; add `.isSearchField` or use `.searchable()` for search. API: `TextField`; `.searchable()` for search; `.isSearchField` trait.

What the user hears with VoiceOver: "Town, Text field; Search, Search field"

### Android

- **Android Views: Yes, with a difference.** Use `EditText`; there is no search variant, so say search in the hint. API: `className = EditText::class.java.name`; `isEditable`; no search variant.
- **Jetpack Compose: Yes, with a difference.** Use `TextField`; say search in the label. API: `BasicTextField` / `TextField` set `editableText` semantics; no search variant.

What the user hears with TalkBack: "Edit box, Town; Edit box, Search"

### React Native

- **React Native: Yes, and it sounds the same.** Use `TextInput`; `accessibilityRole="search"` for a search field. `role="searchbox"` gets no iOS trait. API: `accessibilityRole="search"` for search (`role="searchbox"` gets no iOS trait); no `textbox` value, `TextInput` provides it.

### Flutter

- **Flutter: Yes, with a difference.** Use `TextField`; the search input type is web only, so put search in the label. API: `Semantics(textField: true)`, which `TextField` sets; Android `EditText`, iOS a text-input proxy object; `inputType: SemanticsInputType.search` reaches only the web, the iOS bridge never sets the search field trait.

## Why

The web says "edit text" and "search text field". iOS said "Text field" and, with the search trait, "Search field". Android said "Edit box" for both; nothing marks a search field in Views or Compose, and Flutter's search input type reaches only the web.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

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
UlKit: UlSearch Bar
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
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Search (UIKit), Search field, Double-tap to edit." for a `UISearchBar`
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Town, Text field, Double-tap to edit."; "Search, Search field, Double-tap to edit." for the `.isSearchField` trait
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Town (Views), edit box"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Edit box, Town" and "Edit box, Search"; nothing marks the search field
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Town edit text"; "search text field blank"

---

Sources and index: [Appt input-label](https://github.com/appt-org/accessibility-code-examples/tree/main/input-label), [Roles](../roles.md)
