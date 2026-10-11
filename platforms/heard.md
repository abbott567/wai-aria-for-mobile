# Heard on devices

Every screen-reader announcement logged against an entry, generated from the `heard` and `web_heard` fields in `data/`. Quotes are as transcribed at the time; the device, OS, screen reader and date are given with each.

## States and properties

### `aria-label`

- **Web:** Safari on macOS with VoiceOver, 25 Sep 2026: "Search, button"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Search, button"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Search, magnifying glass, button" with `semantics { contentDescription }` on an icon button whose child text was the emoji; "Search, button" with `clearAndSetSemantics`

### `aria-labelledby`

- **Web:** Safari on macOS with VoiceOver, 25 Sep 2026: "Postcode, Postcode, edit text"
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Postcode, text field, double tap to edit" with the label written into `accessibilityLabel`
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Postcode, text field" for the `accessibilityLabeledPair` content; "Postcode, labelled content, text field, double tap to edit" for `LabeledContent` whose label text was "Postcode (LabeledContent)"
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Postcode, edit box for Postcode, double tap to edit text, double tap and hold to long press, actions available" with `labelFor`

### `aria-describedby`

- **Web:** Safari on macOS with VoiceOver, 25 Sep 2026: "Open report, opens in a new window, button"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Open report, hint, button, opens in a new window" with `accessibilityHint`, the hint after the role and a pause; "Open report, custom content, note, opens in a new window, button" with `accessibilityCustomContent("Note", ..., importance: .high)`, inline before the role. The words "hint" and "custom content" were part of the buttons' own labels
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Open report, opens in a new window, open report, button, double tap to activate" for a button with the hint appended to `contentDescription`; the description was spoken, then the child text again

### `aria-hidden`

- **Web:** Safari on macOS with VoiceOver, 25 Sep 2026: "Featured item"; the star was skipped
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: nothing; the image view with `isAccessibilityElement = false` was not focusable and was skipped
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Featured item"; the star with `accessibilityHidden(true)` was skipped
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Featured item"; the star with `hideFromAccessibility()` was skipped

### `aria-expanded`

- **Web:** Safari on macOS with VoiceOver, 1 Oct 2026: "Show details, collapsed, button"; after activation "Show details, expanded, button"; then "Delivery takes 3 to 5 days"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Show details collapsed button"; after activation "Show details expanded button" at once
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Show details, collapsed, button" with `accessibilityValue`; after activation "Show details, expanded"; then "Delivery takes 3 to 5 days"
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Collapsed, collapsed, show details views, button, double tap to activate, actions available..." for a button with `ACTION_EXPAND` added and `setStateDescription("Collapsed")`. Double tap did nothing and the expand action said "action not supported" because the probe had not implemented either; fixed afterwards
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026, after the fix: "Collapsed, show details views actions only, button, double tap to activate, actions available, use tap with three fingers to view"; on activation only a muted beep until focus left and returned, then "Expanded, show details views actions only, button..."
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Collapsed, collapsed, show details, button, double tap to activate, actions available, swipe up or swipe down and double tap to activate" with both the expand action and `stateDescription = "Collapsed"`; after activation "Expanded, expanded, show details, button..."; then "Delivery takes 3 to 5 days". The state was spoken once by TalkBack from the action and once from the description
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026, second pass: actions only, "Collapsed, show details, actions only, button, double tap to activate, actions available, use tap with three fingers to view"; on activation only a muted beep, no announcement, until focus left and returned, then "Expanded, show details, actions only, button...". Actions plus stateDescription, "Collapsed, collapsed, show details, actions plus state description, button..."; on activation "Expanded" at once; on return "Expanded, expanded, ..."

### `aria-checked`

- **Web:** Safari on macOS with VoiceOver, 1 Oct 2026: "ticked, tickbox, agree to terms, ticked, tickbox"; "white rectangle, select all, mixed, tickbox" where the rectangle was an unhidden glyph in the probe; neither responded to Space or Enter because the probe lacked a key handler, fixed afterwards, after which Space gave "unticked"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Agree to terms ticked tickbox"; after activation "unticked Agree to terms tickbox" at once; on return "Agree to terms unticked tickbox"
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 1 Oct 2026: "Agree to terms, switch button, checked, double tap to toggle setting" for the `.toggleButton` trait + value; activation said "Checked" and the value never changed because the probe had no handler, fixed afterwards, after which activation said "Unchecked"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 1 Oct 2026: "Agree to terms, switch button, checked, double tap to toggle setting" for `.isToggle` + value; on toggle "Unchecked"; on return "Agree to terms, switch button, unchecked, double tap to toggle setting". Mixed: "Select all, switch button, mixed, double tap to toggle setting" and "Mixed" on activation, the value being the probe's own string
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Ticked, agree to terms, views, custom checkable, double tap to toggle" for a `TextView` whose node was made checkable and checked through a delegate; a double tap gave only a beep because the probe's click event carried no checked flag, fixed afterwards
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026, after the fix: "Agree to terms views custom checkable, double tap to toggle" with no state, and only a beep on double tap. A node dump showed the node checkable and unchecked at that moment, so the taps had worked; TalkBack 17 simply says nothing for an unchecked custom checkable node, on focus or on change, while saying "Ticked" when it is checked
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Ticked, agree to terms, tickbox, double tap to toggle" for `toggleable(role = Checkbox)`; on toggle only a muted beep; on return "Agree to terms, tickbox, double tap to toggle" with no unticked state spoken. Mixed: "Partially ticked, select all mixed, tickbox, double tap to toggle" for `triStateToggleable(Indeterminate)`, unchanged on activation by design
- **Flutter:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Agree to terms, 1, button", then "Agree to terms, 0" on activation, for a UIKit re-creation of the tree Flutter's bridge builds

### `aria-selected`

- **Web:** Safari on macOS with VoiceOver, 1 Oct 2026: "Inbox, selected, tab, 1 of 2" and "Sent, tab, 2 of 2"; selection is static in the probe
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 1 Oct 2026: "Selected, inbox, button" and "Sent, button" for `.isSelected` on the first of two buttons; static in the probe
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Selected, inbox views, button, out of list, double tap to activate" for a `Button` with `isSelected = true`; "out of list" marked leaving the Compose group above it; static in the probe
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Selected, inbox, tab 1 of 2" and "Sent, tab 2 of 2, double tap to activate" for `selectable(role = Tab)` inside `selectableGroup()`; static in the probe

### `aria-pressed`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Bold selected toggle button"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Bold selected toggle button"; after activation "Bold toggle button"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Bold, Switch button, On, Double-tap to toggle setting." for `.isToggle` + value
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Bold on, switch" for a `ToggleButton` widget
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ticked, capital B, tick box" for Material 3's `FilledIconToggleButton`; a click said nothing, and on return the state was gone: "capital B, tick box"

### `aria-disabled`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Submit dimmed button"
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Submit, Button" for a `UIButton` with `isEnabled = false` inside a SwiftUI wrapper, with no "dimmed"; whether the wrapper dropped the trait is untested
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Submit, dimmed, Button" for `.disabled(true)`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Submit (Views), button, disabled"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Submit, button, disabled" for `enabled = false`; "Submit (semantics disabled), disabled" for a text with `semantics { disabled() }`

### `aria-current`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "current page link Home", then "link Orders", "link Account", inside "Site navigation"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "selected, Home, Link", then "Orders, Link", "Account, Link"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Selected, Home, button", "Not selected, Orders, button" for `semantics { role = Role.Button; selected }`; a selected button is told apart from the others, but nothing says page

### `aria-busy`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Loading results website region busy"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Loading results"; the `.updatesFrequently` trait added nothing audible
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Loading results", nothing more

### `aria-invalid` + `aria-errormessage`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "craig@ Insertion at beginning of text. Email invalid data email field", then "Enter an email address in the correct format" as the next item
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "craig at, invalid, enter an email address in the correct format, Text field, Double-tap to edit." with the error written into `accessibilityValue`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Error: Enter an email address in the correct format, craig@, edit box, Email" for `TextField(isError = true)` with `semantics { error() }`; the error is spoken first

### `aria-live` (+ `aria-atomic`, `aria-relevant`)

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Add item button", then "0 items in basket" on the region itself
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after activating Add item, "1 items in basket" at once
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Add item was followed by "1 items in basket" from `AccessibilityNotification.Announcement` at low priority
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: focusing the region read "0 items in basket"; clicking Add item was followed at once by "1 items in basket" with no focus change, for `liveRegion = Polite` plus the `contentDescription` workaround

### `aria-modal`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Delete item button"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after activating Delete item, "Delete this item? web dialogue with 4 items Cancel button"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Delete item was followed by "Delete this item?, Heading", focus landing on the sheet's heading
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: clicking Delete item was followed by "Delete this item?", the `AlertDialog` title, with focus moved into the dialog

### `aria-valuenow` / `valuemin` / `valuemax` / `valuetext`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "40 percent Volume slider"
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Volume, 40 percent, adjustable, Swipe up or down with one finger to adjust the value." for the `.adjustable` trait with increment and decrement
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Volume 40 percent, adjustable, Swipe up or down with one finger to adjust the value."
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "40.0 per cent, Volume, progress bar" for a `TextView` given only `setRangeInfo()`; range info alone makes TalkBack call it a progress bar
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "40 percent, Volume, slider" with the hint "Swipe up or swipe down to adjust" for `progressSemantics` + `setProgress`

### `aria-haspopup`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Options menu pop-up button"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Options (system Menu), Button, Pop-up button, Double-tap to activate the picker" for a `Menu`; "Options (custom, hint), Button, Opens a menu" for a button with a hint
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the system `Menu` moved the cursor to "Rename, Button"
- **Android Views:** Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Filters, button" then "Double-tap to activate" for a button with `setCanOpenPopup(true)`, identical to a plain button
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Options, button" for the trigger of a `DropdownMenu`

### `aria-level` (with `role="heading"`)

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "heading level 2 Delivery"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery" with no heading word at all for `.accessibilityHeading(.h2)` on its own; "Returns, Heading." for `.isHeader`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Returns (Views heading), heading"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Delivery, heading"

### `aria-posinset` / `aria-setsize`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "list 3 items", "Apples 1 of 3", "Pears 2 of 3", "Plums", "end of list"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Apples", "Pears", "Plums", no position
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Apples (Views), 1 of 3, in list, 3 items" for `setCollectionInfo()` + `setCollectionItemInfo()`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Apples, 1 of 3, in list, 3 items", "Pears, 2 of 3", "Plums, 3 of 3" for `collectionInfo` + `collectionItemInfo`

### `aria-required`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Name required edit text"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Name (required), Text field, Double-tap to edit."
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Edit box, Name (required)"; the word comes only from the label

### `aria-roledescription`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Welcome slide" on entering the region, then "Welcome to the tour", "end of Welcome slide"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Welcome, slide", the word coming from the label
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Welcome to the tour (Views), Slide" for `setRoleDescription("Slide")`

### `aria-controls` / `aria-owns` / `aria-flowto`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Toggle filters button"; the controlled panel was hidden
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after activating Toggle filters, nothing was spoken; the controlled panel appeared silently
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Toggle filters, Button"; the panel was hidden so sort priority had nothing to reorder

## Roles

### `button`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Save button"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Save, Button"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Save, button" for `Button`, and the same for a `Box` with `clickable(role = Role.Button)`

### `link`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Read the", "link delivery policy", "."
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery policy, Button, Link" for a `Link` view, both traits spoken; "Read the, delivery policy, Link, ." for a markdown link in `Text`, the link being its own element
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Read the delivery policy (Views)." with the hint "Double-tap to open link" for a `URLSpan`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Read the delivery policy." with the hint "Double-tap to open link" for a `LinkAnnotation.Url`; no link role is spoken, the hint carries it

### `checkbox`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Send me updates ticked tickbox"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Send me updates ticked tickbox"; after activation "unticked Send me updates tickbox" at once
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Send me updates (Toggle), Switch button, on, Double-tap to toggle setting." for `Toggle`; "Send me updates, Switch button, checked, Double-tap to toggle setting." for `.isToggle` + value
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ticked, Send me updates (Views), tick box" for a `CheckBox` widget; a click was followed at once by "not ticked"; on return "not ticked, Send me updates (Views), tick box"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ticked, Send me updates, tick box" for `toggleable(role = Checkbox)`; a click said nothing; on return "Send me updates, tick box" with no state

### `radio` / `radiogroup`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Delivery speed group", "Standard selected radio button, 1 of 2", "Express radio button, 2 of 2", "end of Delivery speed group"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery speed, selected, Standard, Button" on entering the `.contain` group, then "Express, Button"; the group name is spoken once on entry
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "selected, Standard (Views), radio button" and "not selected, Express (Views), radio button" for a `RadioGroup`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Selected, Standard, radio button, 1 of 2, in list, 2 items" and "Not selected, Express, radio button, 2 of 2" for `selectable(role = RadioButton)` in a `selectableGroup()`

### `switch`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Notifications on switch"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Notifications on switch"; after activation "off Notifications switch" at once
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Notifications (UIKit), Switch button, on, Double-tap to toggle setting." for a `UISwitch`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ON, Notifications (Views), switch" for a `Switch` widget
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "On, Notifications, switch" for `toggleable(role = Switch)`; a click was followed at once by "Off"; on return "Off, Notifications, switch"

### `textbox` / `searchbox`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Town edit text"; "search text field blank"
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Search (UIKit), Search field, Double-tap to edit." for a `UISearchBar`
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Town, Text field, Double-tap to edit."; "Search, Search field, Double-tap to edit." for the `.isSearchField` trait
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Town (Views), edit box"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Edit box, Town" and "Edit box, Search"; nothing marks the search field

### `combobox` / `listbox` / `option`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "United Kingdom Country pop-up button"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Country, United Kingdom, Button, Pop-up button, Double-tap to activate the picker" for a `Picker` with `.menu` style
- **Android Views:** Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Sort order, drop down list" then "Double-tap to change" for a button whose node class name was set to `android.widget.Spinner`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Country (Views, Spinner class), drop-down menu" with the hint "Double-tap to change"; TalkBack 17 says drop-down menu where 15 said drop down list
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "United Kingdom, edit box, Country, drop-down menu" for an `ExposedDropdownMenuBox`

### `slider`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "60 Brightness slider"
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Brightness (UIKit), 60%, adjustable, Swipe up or down with one finger to adjust the value." for a `UISlider`
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Brightness, 60 per cent, adjustable, Swipe up or down with one finger to adjust the value."
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "60%, Brightness (Views), slider"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "60 per cent, Brightness, slider" with "Swipe up or swipe down to adjust"

### `spinbutton`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "2 Insertion at beginning of text. Quantity incrementable number field"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Quantity: 2, Decrement 2, Button" and "Quantity: 2, Increment 2, Button" for a `Stepper`; VoiceOver exposes it as two buttons, not an adjustable
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "2, slider" for a row with `Role.ValuePicker`, then its parts "Quantity", "Dash, button", "2", "+, button"; the value picker role is spoken as slider

### `progressbar`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Upload 70% progress indicator"; "Working indeterminate progress indicator"
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Upload (UIKit), 70%" for a `UIProgressView`, no role word
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Upload, 70 per cent" and, indeterminate, "Working."; no role word at all
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "70%, Upload (Views), progress bar"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "70 per cent, Upload, progress bar"; indeterminate "In progress, Working, progress bar"

### `heading`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "heading level 3 Your basket"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Your basket, Heading."
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Your basket, heading"

### `img`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "A red bicycle leaning on a wall image"; the decorative image was silent
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "A red bicycle leaning on a wall, , Image"; the decorative dot was silent
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "A red bicycle leaning on a wall, image" for `Role.Image`

### `list` / `listitem`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "list 3 items", "Apples 1 of 3" ... "end of list"; the ordered list as "list 2 items", "1. Boil water 1 of 2", "2. Add tea 2 of 2"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Apples", "Pears", "Plums", nothing about a list
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Apples, 1 of 3, in list, 3 items", "Pears, 2 of 3", "Plums, 3 of 3"

### `table` / `grid` / `row` / `cell`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Prices table 2 columns, 3 rows", "Item column 1 of 2", "row 2 of 3 Item Apples column 1 of 2", "Price £1.20 column 2 of 2"; the header is read with each cell
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Prices, Item" on entering the `.contain` grid, then "Price", "Apples", "£1.20", "Pears", "£1.50" with no row, column or header
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Item, row 1, column 1, in grid Prices, 3 rows, 2 columns", "Price, column 2", "Apples, row 2, column 1", "£1.20, column 2"; position yes, header association no

### `tablist` / `tab` / `tabpanel`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Order tab group", "Summary selected tab, 1 of 2", "Items tab, 2 of 2", "Summary tab panel", "Two items, £2.70", "end of Summary tab panel"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Items tab, 2 of 2"; after activation "Items selected tab, 2 of 2" at once
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Order, selected, Summary, Tab, 1 of 2" and "Items, Tab, 2 of 2" for buttons inside a `.contain` container with the `.isTabBar` trait; the panel text was "Two items, £2.70" with no role
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the Items tab announced nothing at once; on return it read "selected, Items, Tab, 2 of 2"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "selected, Summary, tab, 1 of 2, in list, 2 items", "Items, tab, 2 of 2" for a `TabRow`; clicking Items was followed by "Items" then "selected"; the panel text was "Two items, £2.70, out of list" with no panel role

### `menu` / `menuitem`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "menu bar Edit", "Cut menu item (1 of 3)", "Copy menu item (2 of 3)", "Paste menu item (3 of 3)"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Edit, Button, Pop-up button, Double-tap to activate the picker" for a `Menu`
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the `Menu` was followed by "Rename, Button", VoiceOver's cursor landing on the first item, which is spoken as a plain button
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the Edit `Menu` was followed by "Cut, Button"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Edit, button" for the trigger; clicking it was followed by "Cut", the first `DropdownMenuItem`, spoken with no menu or item role

### `dialog` / `alertdialog`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Open dialog button", "Open alert dialog button"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after Open dialog, "Name edit text", focus moved into the dialog; after Open alert dialog, "Keep button"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Open dialog was followed by "Edit name, Heading", the sheet's heading; Open alert dialog by "Discard changes?", the alert title; nothing said dialog or alert
- **Android Views:** Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Dynamic pane" once, when a pane with `setAccessibilityPaneTitle` became visible; nothing when focus moved into it; nothing for a pane present at launch
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: clicking Open alert dialog was followed by "Discard changes?", the `AlertDialog` title; clicking Open dialog, a plain `Dialog` whose content had `paneTitle = "Edit name"`, was followed only by "Done, button", the pane title unspoken

### `alert` / `status`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Save draft button", "Break connection button"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after Save draft, "Saved at 17:53:03" at once from the status role; after Break connection, "Connection lost" from the alert role
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Save draft was followed at once by "Saved" (low priority) and Break connection by "Connection lost" (high priority)
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: clicking Save draft was followed at once by "Saved at 13728" from the Polite region, and Break connection by "Connection lost" from the Assertive one

### `tooltip`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Info Prices include VAT button", then "Prices include VAT" as its own item
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Info, Button, Prices include VAT" for a hint
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Info (Views), button, Prices include VAT" with the hint "Double-tap and hold to show tooltip" for `tooltipText`; the tooltip text is spoken after the role

### `group` / `region`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Delivery options group", "Standard button", "Express button", "end of Delivery options group"; the region's text "Two items, £2.70"
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery options, Standard, Button" then "Express, Button" for `accessibilityContainerType = .semanticGroup` with a label
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Combined name" and nothing more for a label and `TextField` under `.accessibilityElement(children: .combine)` in a `List`; the field could not be reached
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery options, Standard, Button" then "Express, Button" for `.contain` plus a label, the group name spoken once on entry; "Basket summary" alone for `.combine` with a label, the children's text replaced
- **Android Views:** Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Standard, button" and "Express, button" inside a `ViewGroup` with `contentDescription` "Delivery options"; the group was never mentioned
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Standard, button", "Express, button" inside a row with `isTraversalGroup` and a `contentDescription`, the group name never spoken; "Two items, . £2.70" as one element for `mergeDescendants`; "Region with paneTitle" with the title unspoken on focus

### `banner` / `navigation` / `main` / `contentinfo`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "end of main", "content information" at the foot of the page; the landmarks are reachable by the rotor

### `separator`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Before the rule", "horizontal separator", "After the rule"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Before the rule" then "After the rule"; the `Divider` was silent
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Before the rule" then "After the rule"; the `HorizontalDivider` was silent

### `presentation` / `none`

- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Not announced as a list", "Text after a presentational image"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Text after a presentational image"; the hidden image was silent
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Text after a presentational image"; the glyph under `clearAndSetSemantics {}` was silent
