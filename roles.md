# Roles

23 entries covering the ARIA roles most likely to come up in a mobile annotation. 5 map exactly on every platform; 11 rate Weak, mostly because iOS has no role for them. Same layout and tags as `states-and-properties.md`; see `README.md` for the mechanism tags and fidelity scale. Appt's [accessibility-role](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-role) folder covers the concept generically (UIKit traits, Android `className` or role description, RN `accessibilityRole`) but does not list roles one by one.

How each platform carries a role:

- **UIKit** has `accessibilityTraits`, a small set of flags (`.button`, `.link`, `.header`, `.image`, `.adjustable`, `.searchField`, `.tabBar`, `.toggleButton`, and so on). Most ARIA roles have no trait; the role comes from using the matching system control, or is lost.
- **SwiftUI** uses the same traits through `.accessibilityAddTraits()`, plus a few role-shaped modifiers (`.accessibilityHeading()`, `.accessibilityRepresentation {}`). Its trait set also has `.isStaticText`, `.isSummaryElement`, `.isSearchField`, `.isTabBar`, `.isModal`, `.startsMediaSession`, `.allowsDirectInteraction` and `.causesPageTurn`; only the search field, tab bar and modal ones line up with anything in ARIA.
- **Android Views** reads the role from the node's `className`. Set it to the class of the nearest framework widget (`Button::class.java.name`) or fall back to `setRoleDescription()` for free text. `setCollectionInfo()`, `setHeading()` and `setLiveRegion()` carry the structural roles.
- **Jetpack Compose** has `Role`, a closed set: `Button`, `Checkbox`, `Switch`, `RadioButton`, `Tab`, `Image`, `DropdownList`, `ValuePicker`, `Carousel`. Nine in the current source; Appt lists the first eight and `Carousel` is the newest. Anything else is a semantics property (`heading()`, `collectionInfo`, `progressBarRangeInfo`, `paneTitle`) or nothing.
- **React Native** has `role` (web names, newer) and `accessibilityRole` (RN names, older). Both are closed sets: `role` accepts the full WAI-ARIA role list, `accessibilityRole` a list of 39 platform-flavoured names. On iOS only button, link, image, header, search, adjustable, switch, tab bar, text, summary, keyboard key and progress bar produce a UIKit trait. RN speaks a further set of roles as value text on iOS (checkbox, radio, tab, tablist, menu, combobox, spinbutton, alert, toolbar and a few more), and every other role does nothing there. The trait table is keyed by the old names, so `role="slider"` and `role="searchbox"` get no iOS trait where `accessibilityRole="adjustable"` and `"search"` do. The `role` value is given first where the two differ.
- **Flutter** has the most ARIA-shaped vocabulary of any platform here: a `SemanticsRole` enum of 33 values (tabs, tables, menus, dialogs, landmarks, tooltip, status, alert) plus flag properties (`button`, `link`, `header`, `image`, `textField`, `slider`, `checked`, `toggled`). But on 25 September 2026 the iOS bridge ignored `SemanticsRole` entirely and the Android bridge used it for six roles (progress bar, combo box, menu, list, radio group, menu item). That Android mapping is recent: a progress-bar mapping landed in the engine in March 2026 and the rest on 16 June 2026, so older engines ignore roles on Android too; a slider role was added and reverted in September 2026. Everything else the screen reader hears comes from the flags. The Flutter line gives the Dart API, then what each bridge makes of it.

## `button`

**Fidelity: Exact**

- **Appt:** [accessibility-role](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-role)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Save button"
- **UIKit** (Exact): `.button` trait; `UIButton` sets it (state)
- **SwiftUI** (Exact): `Button`; `.accessibilityAddTraits(.isButton)` on anything else (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Save, Button"
- **Android Views** (Exact): `className = Button::class.java.name` on the node; `Button` widget sets it (state)
- **Jetpack Compose** (Exact): `Modifier.clickable(role = Role.Button)` or `semantics { role = Role.Button }` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Save, button" for `Button`, and the same for a `Box` with `clickable(role = Role.Button)`
- **React Native** (Exact): `role="button"` / `accessibilityRole="button"` (state)
- **Flutter** (Exact): `Semantics(button: true)`; iOS `.button`, Android `Button` class (state)

## `link`

**Fidelity: Weak** - Android has no link role for a standalone view. TalkBack announces "link" only for spans inside text.

- **Appt:** [accessibility-link](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-link)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Read the", "link delivery policy", "."
- **UIKit** (Exact): `.link` trait; `UITextView` with `dataDetectorTypes` exposes inline links (state)
- **SwiftUI** (Exact): `Link`; `.accessibilityAddTraits(.isLink)`; the `link` attribute on an `AttributedString` for inline links (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery policy, Button, Link" for a `Link` view, both traits spoken; "Read the, delivery policy, Link, ." for a markdown link in `Text`, the link being its own element
- **Android Views** (Partial): none as a class; `setRoleDescription("Link")` or `URLSpan` in a `TextView` for inline links (value)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Read the delivery policy (Views)." with the hint "Double-tap to open link" for a `URLSpan`
- **Jetpack Compose** (Weak): none in `Role`; `LinkAnnotation.Url` in an `AnnotatedString` for inline links (compose-ui 1.7.0+) (state / none)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Read the delivery policy." with the hint "Double-tap to open link" for a `LinkAnnotation.Url`; no link role is spoken, the hint carries it
- **React Native** (Exact): `role="link"` / `accessibilityRole="link"` (state)
- **Flutter** (Partial): `Semantics(link: true, linkUrl:)`; iOS `.link`; Android a `URLSpan` when `linkUrl` is set (state)

## `checkbox`

**Fidelity: Weak** - iOS has no checkbox role; VoiceOver never says "checkbox". Pair with the `aria-checked` entry.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Send me updates ticked tickbox"
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Send me updates ticked tickbox"; after activation "unticked Send me updates tickbox" at once
- **UIKit** (Partial): none as a trait; `.toggleButton` + value (iOS 17+), or `.button` + value `"checked"` (state / value)
- **SwiftUI** (Partial): `Toggle` with `.checkboxStyle` on macOS only; `.isToggle` trait + value on iOS (state / value)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Send me updates (Toggle), Switch button, on, Double-tap to toggle setting." for `Toggle`; "Send me updates, Switch button, checked, Double-tap to toggle setting." for `.isToggle` + value
- **Android Views** (Exact): `className = CheckBox::class.java.name` + `isCheckable` + `isChecked` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ticked, Send me updates (Views), tick box" for a `CheckBox` widget; a click was followed at once by "not ticked"; on return "not ticked, Send me updates (Views), tick box"
- **Jetpack Compose** (Partial): `Modifier.toggleable(role = Role.Checkbox)`; on TalkBack 17 the unchecked state is silent and a toggle gives only a beep, where the Views `CheckBox` says "not ticked" (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ticked, Send me updates, tick box" for `toggleable(role = Checkbox)`; a click said nothing; on return "Send me updates, tick box" with no state
- **React Native** (Partial): `role="checkbox"` / `accessibilityRole="checkbox"` + `accessibilityState={{ checked }}`; no iOS trait, RN speaks "checkbox" as value text (state / value)
- **Flutter** (Weak): `Semantics(checked:)`; Android `CheckBox` class; iOS button trait + value "1" / "0", which VoiceOver reads literally, no checkbox role (state / value)

## `radio` / `radiogroup`

**Fidelity: Weak** - iOS has no radio role or group container. Android and Compose have both.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Delivery speed group", "Standard selected radio button, 1 of 2", "Express radio button, 2 of 2", "end of Delivery speed group"
- **UIKit** (Weak): none; `.button` + `.selected` trait, group via `accessibilityContainerType` or a label prefix (workaround)
- **SwiftUI** (Weak): `Picker` with `.pickerStyle(.radioGroup)` on macOS only; `.isSelected` trait on iOS (workaround)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery speed, selected, Standard, Button" on entering the `.contain` group, then "Express, Button"; the group name is spoken once on entry
- **Android Views** (Exact): `className = RadioButton::class.java.name` + `isChecked`; `RadioGroup` widget for the group (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "selected, Standard (Views), radio button" and "not selected, Express (Views), radio button" for a `RadioGroup`
- **Jetpack Compose** (Exact): `Modifier.selectable(role = Role.RadioButton)`; `Modifier.selectableGroup()` on the parent (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Selected, Standard, radio button, 1 of 2, in list, 2 items" and "Not selected, Express, radio button, 2 of 2" for `selectable(role = RadioButton)` in a `selectableGroup()`
- **React Native** (Partial): `role="radio"` / `accessibilityRole="radio"` + `accessibilityState={{ checked }}`; `role="radiogroup"` / `accessibilityRole="radiogroup"`; both spoken as value text on iOS (state / value)
- **Flutter** (Partial): `Semantics(checked:, inMutuallyExclusiveGroup: true)`; Android `RadioButton` class, `SemanticsRole.radioGroup` becomes `RadioGroup`; iOS button + selected, no group (state)

## `switch`

**Fidelity: Partial** - Custom iOS switches are announced as toggle buttons ("On" / "Off"), not switches.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Notifications on switch"
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Notifications on switch"; after activation "off Notifications switch" at once
- **UIKit** (Partial): `UISwitch` announces "switch button" through a private trait, whose raw value RN hard-codes; custom views have only `.toggleButton` (iOS 17+) (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Notifications (UIKit), Switch button, on, Double-tap to toggle setting." for a `UISwitch`
- **SwiftUI** (Exact): `Toggle` (state)
- **Android Views** (Exact): `className = Switch::class.java.name` + `isCheckable` + `isChecked` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ON, Notifications (Views), switch" for a `Switch` widget
- **Jetpack Compose** (Exact): `Modifier.toggleable(role = Role.Switch)` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "On, Notifications, switch" for `toggleable(role = Switch)`; a click was followed at once by "Off"; on return "Off, Notifications, switch"
- **React Native** (Exact): `role="switch"` / `accessibilityRole="switch"` + `accessibilityState={{ checked }}`; on iOS RN applies the private switch trait (state)
- **Flutter** (Exact): `Semantics(toggled:)`; Android `Switch` class; iOS a hidden native `UISwitch` proxy, so VoiceOver says switch (state)

## `textbox` / `searchbox`

**Fidelity: Partial** - Only iOS and RN distinguish search from a plain text field.

- **Appt:** [input-label](https://github.com/appt-org/accessibility-code-examples/tree/main/input-label)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Town edit text"; "search text field blank"
- **UIKit** (Exact): `UITextField` / `UITextView` announce "text field"; `.searchField` trait for search (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Search (UIKit), Search field, Double-tap to edit." for a `UISearchBar`
- **SwiftUI** (Exact): `TextField`; `.searchable()` for search; `.isSearchField` trait (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Town, Text field, Double-tap to edit."; "Search, Search field, Double-tap to edit." for the `.isSearchField` trait
- **Android Views** (Partial): `className = EditText::class.java.name`; `isEditable`; no search variant (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Town (Views), edit box"
- **Jetpack Compose** (Partial): `BasicTextField` / `TextField` set `editableText` semantics; no search variant (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Edit box, Town" and "Edit box, Search"; nothing marks the search field
- **React Native** (Exact): `accessibilityRole="search"` for search (`role="searchbox"` gets no iOS trait); no `textbox` value, `TextInput` provides it (state)
- **Flutter** (Partial): `Semantics(textField: true)`, which `TextField` sets; Android `EditText`, iOS a text-input proxy object; `inputType: SemanticsInputType.search` reaches only the web, the iOS bridge never sets the search field trait (state)

## `combobox` / `listbox` / `option`

**Fidelity: Weak** - Only RN names all three. Native platforms model the trigger as a pop-up button or spinner and the options as selected rows.

- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "United Kingdom Country pop-up button"
- **UIKit** (Weak): none; `UIPickerView` or a presented list of `.button` rows; say "pop-up button" in a hint (workaround)
- **SwiftUI** (Partial): `Picker` with `.menu` style announces "pop-up button" (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Country, United Kingdom, Button, Pop-up button, Double-tap to activate the picker" for a `Picker` with `.menu` style
- **Android Views** (Partial): `className = Spinner::class.java.name` for the trigger, which TalkBack 15 announces as "Drop down list" with a "Double-tap to change" hint (device test 25 Sep 2026); `ListView` + `isSelected` items for the list (state)
  - Heard: Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Sort order, drop down list" then "Double-tap to change" for a button whose node class name was set to `android.widget.Spinner`
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Country (Views, Spinner class), drop-down menu" with the hint "Double-tap to change"; TalkBack 17 says drop-down menu where 15 said drop down list
- **Jetpack Compose** (Partial): `Role.DropdownList` on the trigger, as `ExposedDropdownMenuBox` does; `Modifier.selectable()` items in a `LazyColumn` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "United Kingdom, edit box, Country, drop-down menu" for an `ExposedDropdownMenuBox`
- **React Native** (Partial): `role="combobox"` / `accessibilityRole="combobox"`, spoken as value text on iOS; `accessibilityRole="dropdownlist"` exists too; `role="option"` is accepted, `"listbox"` is not (state / value)
- **Flutter** (Weak): `SemanticsRole.comboBox`; Android `Spinner` class; iOS nothing (state / none)

## `slider`

**Fidelity: Exact** - Every platform has a swipe-to-adjust idiom. See the `aria-valuenow` entry for what the value string carries.

- **Appt:** [accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "60 Brightness slider"
- **UIKit** (Exact): `.adjustable` trait + `accessibilityValue` + `accessibilityIncrement()` / `Decrement()`; `UISlider` sets it (state + action)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Brightness (UIKit), 60%, adjustable, Swipe up or down with one finger to adjust the value." for a `UISlider`
- **SwiftUI** (Exact): `Slider`; `.accessibilityAdjustableAction {}` on anything else (state + action)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Brightness, 60 per cent, adjustable, Swipe up or down with one finger to adjust the value."
- **Android Views** (Exact): `className = SeekBar::class.java.name` + `setRangeInfo()` + `ACTION_SET_PROGRESS` (state + action)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "60%, Brightness (Views), slider"
- **Jetpack Compose** (Exact): `Slider`; `Modifier.progressSemantics(value, range)` + `semantics { setProgress {} }` (state + action)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "60 per cent, Brightness, slider" with "Swipe up or swipe down to adjust"
- **React Native** (Exact): `accessibilityRole="adjustable"` (`role="slider"` gets no iOS trait) + `accessibilityValue={{ min, max, now }}` + `accessibilityActions` increment / decrement (state + action)
- **Flutter** (Exact): `Semantics(slider: true, value:)` + `onIncrease` / `onDecrease`; iOS `.adjustable`, Android `SeekBar` (state + action)

## `spinbutton`

**Fidelity: Weak** - Native platforms fold spinbutton into the same adjustable idiom as slider.

- **Appt:** [accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "2 Insertion at beginning of text. Quantity incrementable number field"
- **UIKit** (Partial): `.adjustable` trait; `UIStepper` (state + action)
- **SwiftUI** (Partial): `Stepper`, which VoiceOver exposes as separate increment and decrement buttons; `.accessibilityAdjustableAction {}` for a real adjustable (state + action)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Quantity: 2, Decrement 2, Button" and "Quantity: 2, Increment 2, Button" for a `Stepper`; VoiceOver exposes it as two buttons, not an adjustable
- **Android Views** (Weak): none; `NumberPicker` widget, or `setRangeInfo()` + role description (workaround)
- **Jetpack Compose** (Partial): `Role.ValuePicker`, which expects scroll events; `progressSemantics` + `setProgress` (state + action)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "2, slider" for a row with `Role.ValuePicker`, then its parts "Quantity", "Dash, button", "2", "+, button"; the value picker role is spoken as slider
- **React Native** (Partial): `role="spinbutton"` / `accessibilityRole="spinbutton"`; spoken as value text on iOS, no trait (state / value)
- **Flutter** (Weak): `SemanticsRole.spinButton` exists but does nothing on mobile; use the slider machinery (workaround)

## `progressbar`

**Fidelity: Partial** - Indeterminate is expressible everywhere except UIKit, which has no flag for it.

- **Appt:** [accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Upload 70% progress indicator"; "Working indeterminate progress indicator"
- **UIKit** (Partial): `UIProgressView` announces "progress indicator"; `.updatesFrequently` trait + value for custom (state / value)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Upload (UIKit), 70%" for a `UIProgressView`, no role word
- **SwiftUI** (Partial): `ProgressView`, spoken as label and value with no role word (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Upload, 70 per cent" and, indeterminate, "Working."; no role word at all
- **Android Views** (Exact): `className = ProgressBar::class.java.name` + `setRangeInfo()` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "70%, Upload (Views), progress bar"
- **Jetpack Compose** (Exact): `Modifier.progressSemantics(value)`; `progressSemantics()` with no value for indeterminate (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "70 per cent, Upload, progress bar"; indeterminate "In progress, Working, progress bar"
- **React Native** (Partial): `role="progressbar"` / `accessibilityRole="progressbar"` + `accessibilityValue`; on iOS this is the updates-frequently trait plus "progress bar" as value text (state / value)
- **Flutter** (Partial): `SemanticsRole.progressBar`; Android `ProgressBar` class; iOS the value string only (state / value)

## `heading`

**Fidelity: Exact** - Levels are covered in the `aria-level` entry; only SwiftUI has them.

- **Appt:** [screen-headers](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-headers)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "heading level 3 Your basket"
- **UIKit** (Exact): `.header` trait (state)
- **SwiftUI** (Exact): `.accessibilityHeading(.h1)` or `.accessibilityAddTraits(.isHeader)` (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Your basket, Heading."
- **Android Views** (Exact): `setAccessibilityHeading(true)` (state)
- **Jetpack Compose** (Exact): `semantics { heading() }` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Your basket, heading"
- **React Native** (Exact): `role="heading"` / `accessibilityRole="header"` (state)
- **Flutter** (Exact): `Semantics(header: true)` or `headingLevel:`; iOS `.header`, Android `setHeading()` (state)

## `img`

**Fidelity: Exact** - Decorative images: iOS `isAccessibilityElement = false`, Compose `contentDescription = null`, RN omit the role and label.

- **Appt:** [accessibility-role](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-role)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "A red bicycle leaning on a wall image"; the decorative image was silent
- **UIKit** (Exact): `.image` trait; `UIImageView` sets it (state)
- **SwiftUI** (Exact): `Image`; `.accessibilityAddTraits(.isImage)` (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "A red bicycle leaning on a wall, , Image"; the decorative dot was silent
- **Android Views** (Exact): `className = ImageView::class.java.name` (state)
- **Jetpack Compose** (Exact): `Image(contentDescription = ...)` or `semantics { role = Role.Image }` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "A red bicycle leaning on a wall, image" for `Role.Image`
- **React Native** (Exact): `role="img"` / `accessibilityRole="image"` (state)
- **Flutter** (Exact): `Semantics(image: true)`; iOS `.image`, Android `ImageView` class (state)

## `list` / `listitem`

**Fidelity: Weak** - TalkBack announces "list, 10 items" and "in list"; VoiceOver has no list announcement. Neither platform distinguishes ordered from unordered: sequence comes only from reading order and the item index.

- **Appt:** [element-position](https://github.com/appt-org/accessibility-code-examples/tree/main/element-position)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "list 3 items", "Apples 1 of 3" ... "end of list"; the ordered list as "list 2 items", "1. Boil water 1 of 2", "2. Add tea 2 of 2"
- **UIKit** (Weak): none; `UITableView` and `UICollectionView` give container semantics, VoiceOver never says "list" (workaround)
- **SwiftUI** (Weak): `List` (workaround)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Apples", "Pears", "Plums", nothing about a list
- **Android Views** (Exact): `className = ListView::class.java.name` / `RecyclerView`; `setCollectionInfo()` on the container, `setCollectionItemInfo()` on rows (state)
- **Jetpack Compose** (Exact): `LazyColumn` sets `collectionInfo`; `semantics { collectionInfo; collectionItemInfo }` on custom (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Apples, 1 of 3, in list, 3 items", "Pears, 2 of 3", "Plums, 3 of 3"
- **React Native** (Weak): `role="list"` / `accessibilityRole="list"` and `role="listitem"`, Android only; nothing on iOS (state / none)
- **Flutter** (Weak): `SemanticsRole.list` / `.listItem`; Android `ListView` class, and scrollables get collection info from the bridge anyway; iOS nothing (state / none)

## `table` / `grid` / `row` / `cell`

**Fidelity: Weak** - Only Android and Compose carry row and column position. No platform carries a cell-to-header association, so `scope` and `headers` are lost; a genuine WCAG 1.3.1 parity loss worth flagging in annotations. RN accepts the roles but does nothing with them on iOS.

- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Prices table 2 columns, 3 rows", "Item column 1 of 2", "row 2 of 3 Item Apples column 1 of 2", "Price £1.20 column 2 of 2"; the header is read with each cell
- **UIKit** (Weak): none; `UICollectionView` container (workaround)
- **SwiftUI** (Weak): `Table` on macOS only; `Grid` has no semantics (workaround)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Prices, Item" on entering the `.contain` grid, then "Price", "Apples", "£1.20", "Pears", "£1.50" with no row, column or header
- **Android Views** (Partial): `className = GridView::class.java.name`; `setCollectionInfo(rows, cols)` + `setCollectionItemInfo(row, col, heading)` (state)
- **Jetpack Compose** (Partial): `LazyVerticalGrid` sets `collectionInfo`; `collectionItemInfo` for cells (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Item, row 1, column 1, in grid Prices, 3 rows, 2 columns", "Price, column 2", "Apples, row 2, column 1", "£1.20, column 2"; position yes, header association no
- **React Native** (Weak): `role="grid"` / `accessibilityRole="grid"` adds in-grid and out-of-grid announcements on Android; `role="table"`, `"row"`, `"cell"` accepted, no iOS trait (state / none)
- **Flutter** (Weak): `SemanticsRole.table` / `.row` / `.cell` / `.columnHeader` exist; neither mobile bridge reads them (none)

## `tablist` / `tab` / `tabpanel`

**Fidelity: Weak** - `tabpanel` has no native equivalent anywhere.

- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Order tab group", "Summary selected tab, 1 of 2", "Items tab, 2 of 2", "Summary tab panel", "Two items, £2.70", "end of Summary tab panel"
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Items tab, 2 of 2"; after activation "Items selected tab, 2 of 2" at once
- **UIKit** (Partial): `.tabBar` trait on any element that represents an ordered list of tabs (iOS 10+); `UITabBar` items announce "tab, 1 of 3" + `.selected` (state)
- **SwiftUI** (Partial): `TabView`; `.isTabBar` trait on a `.contain` container (iOS 17+), which gives "Tab, 1 of 2" on the children (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Order, selected, Summary, Tab, 1 of 2" and "Items, Tab, 2 of 2" for buttons inside a `.contain` container with the `.isTabBar` trait; the panel text was "Two items, £2.70" with no role
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the Items tab announced nothing at once; on return it read "selected, Items, Tab, 2 of 2"
- **Android Views** (Partial): `className = TabWidget::class.java.name` or `TabLayout`; items use `isSelected` (state)
- **Jetpack Compose** (Partial): `Modifier.selectable(role = Role.Tab)`; `Tab` composable sets it; `selectableGroup()` on the row (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "selected, Summary, tab, 1 of 2, in list, 2 items", "Items, tab, 2 of 2" for a `TabRow`; clicking Items was followed by "Items" then "selected"; the panel text was "Two items, £2.70, out of list" with no panel role
- **React Native** (Partial): `accessibilityRole="tabbar"` maps to the iOS tab bar trait; `role="tablist"` / `accessibilityRole="tablist"` and `role="tab"` / `accessibilityRole="tab"` + `accessibilityState={{ selected }}` are spoken as value text on iOS; `role="tabpanel"` is accepted and does nothing (state / value)
- **Flutter** (Weak): `SemanticsRole.tabBar` / `.tab` / `.tabPanel` exist; neither mobile bridge reads them; `selected` marks the active tab (workaround)

## `menu` / `menuitem`

**Fidelity: Weak** - System menus are fine; custom menus lose the role on iOS and Android Views.

- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "menu bar Edit", "Cut menu item (1 of 3)", "Copy menu item (2 of 3)", "Paste menu item (3 of 3)"
- **UIKit** (Weak): `UIMenu` announces "pop-up button" then a list; custom `.button` rows in a `accessibilityContainerType` group (workaround)
- **SwiftUI** (Weak): `Menu`; no trait for custom (state / none)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Edit, Button, Pop-up button, Double-tap to activate the picker" for a `Menu`
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the `Menu` was followed by "Rename, Button", VoiceOver's cursor landing on the first item, which is spoken as a plain button
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the Edit `Menu` was followed by "Cut, Button"
- **Android Views** (Weak): `PopupMenu` widget; no class for custom menus (workaround)
- **Jetpack Compose** (Partial): `Role.DropdownList` on an `ExposedDropdownMenuBox` anchor; `DropdownMenuItem` is `Role.Button`, its checkbox and radio variants `Role.Checkbox` / `Role.RadioButton`; `DropdownMenu` itself sets no role (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Edit, button" for the trigger; clicking it was followed by "Cut", the first `DropdownMenuItem`, spoken with no menu or item role
- **React Native** (Partial): `role="menu"` / `accessibilityRole="menu"`; `role="menuitem"` / `accessibilityRole="menuitem"`; `menubar` too; all spoken as value text on iOS (state / value)
- **Flutter** (Weak): `SemanticsRole.menu` / `.menuItem` (+ checkbox and radio variants); Android `Spinner` and `MenuItem` classes; iOS nothing (state / none)

## `dialog` / `alertdialog`

**Fidelity: Weak** - Only `alertdialog` has a spoken role natively ("alert" on iOS). See the `aria-modal` entry for focus containment and for where focus lands after close, which is reliable on iOS and not in Compose.

- **Appt:** [accessibility-dialog](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-dialog)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Open dialog button", "Open alert dialog button"
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after Open dialog, "Name edit text", focus moved into the dialog; after Open alert dialog, "Keep button"
- **UIKit** (Partial): `UIAlertController` announces "alert"; custom views use `accessibilityViewIsModal` + `.screenChanged` notification (state)
- **SwiftUI** (Partial): `.alert()` / `.confirmationDialog()` / `.sheet()`; `.isModal` trait on a custom view (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Open dialog was followed by "Edit name, Heading", the sheet's heading; Open alert dialog by "Discard changes?", the alert title; nothing said dialog or alert
- **Android Views** (Partial): `AlertDialog` / `DialogFragment`, which set `className = AlertDialog`; `setPaneTitle()` (API 28, a compat extra before) on custom; TalkBack speaks the title once when the pane appears, never when focus enters it, and at launch the activity title wins over it (device test 25 Sep 2026) (state)
  - Heard: Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Dynamic pane" once, when a pane with `setAccessibilityPaneTitle` became visible; nothing when focus moved into it; nothing for a pane present at launch
- **Jetpack Compose** (Partial): `AlertDialog` / `Dialog`; `Modifier.semantics { paneTitle = "..." }` for custom (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: clicking Open alert dialog was followed by "Discard changes?", the `AlertDialog` title; clicking Open dialog, a plain `Dialog` whose content had `paneTitle = "Edit name"`, was followed only by "Done, button", the pane title unspoken
- **React Native** (Partial): `role="dialog"` / `"alertdialog"`, no iOS trait; `accessibilityRole` has only `"alert"`, spoken as value text on iOS; `Modal` component, `accessibilityViewIsModal` on iOS (state / value)
- **Flutter** (Weak): `SemanticsRole.dialog` / `.alertDialog` exist; neither mobile bridge reads them; `showDialog` sets `scopesRoute` + `namesRoute`, which announce the route name (workaround)

## `alert` / `status`

**Fidelity: Weak** - These roles are implicit live regions. Android has real ones; iOS is announce-it-yourself.

- **Appt:** [accessibility-announcement](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-announcement)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Save draft button", "Break connection button"
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after Save draft, "Saved at 17:53:03" at once from the status role; after Break connection, "Connection lost" from the alert role
- **UIKit** (Weak): none; `UIAccessibility.post(notification: .announcement)` (workaround)
- **SwiftUI** (Weak): `AccessibilityNotification.Announcement("...").post()` (iOS 17+), with `accessibilitySpeechAnnouncementPriority` `.high` for alert and `.low` for status (workaround)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Save draft was followed at once by "Saved" (low priority) and Break connection by "Connection lost" (high priority)
- **Android Views** (Exact): `setAccessibilityLiveRegion(ASSERTIVE)` for alert, `POLITE` for status; `announceForAccessibility()` (state)
- **Jetpack Compose** (Exact): `semantics { liveRegion = LiveRegionMode.Assertive }` / `.Polite` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: clicking Save draft was followed at once by "Saved at 13728" from the Polite region, and Break connection by "Connection lost" from the Assertive one
- **React Native** (Weak): `role="alert"` / `accessibilityRole="alert"`, spoken as "alert" value text on iOS; `role="status"` accepted, nothing on iOS; `accessibilityLiveRegion` Android only; `AccessibilityInfo.announceForAccessibility()` (state / workaround)
- **Flutter** (Weak): `SemanticsRole.alert` / `.status` exist; neither mobile bridge reads them; `liveRegion: true` (polite only) or `SemanticsService.sendAnnouncement()` (workaround)

## `tooltip`

**Fidelity: Weak** - Mobile screen readers have no tooltip concept. Put the text in the hint or the label.

- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Info Prices include VAT button", then "Prices include VAT" as its own item
- **UIKit** (Weak): none; `UIToolTipInteraction` (iOS 15+, iPadOS pointer only); use `accessibilityHint` (workaround)
- **SwiftUI** (Weak): `.help()`, macOS only; use `.accessibilityHint()` (workaround)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Info, Button, Prices include VAT" for a hint
- **Android Views** (Partial): `tooltipText` (API 26); TalkBack 17 speaks it after the role on focus and offers a long-press hint (value)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Info (Views), button, Prices include VAT" with the hint "Double-tap and hold to show tooltip" for `tooltipText`; the tooltip text is spoken after the role
- **Jetpack Compose** (Weak): `TooltipBox` / `PlainTooltip`; no semantics role (workaround)
- **React Native** (Weak): `role="tooltip"` accepted, no iOS trait; `accessibilityHint` (workaround)
- **Flutter** (Partial): `Semantics(tooltip:)`, which the `Tooltip` widget sets; appended to the iOS label, `setTooltipText()` on Android (API 28+) (value)

## `group` / `region`

**Fidelity: Partial** - Two different things are on offer natively, and the annotation should say which. A merged group (SwiftUI `.combine`, Compose `mergeDescendants`, RN `accessible`) makes one focus stop and loses the children as separate elements; that matches a web group only when the children are one unit of meaning, such as a card or a labelled pair. A non-merging container (UIKit `.semanticGroup`, SwiftUI `.contain`, Compose `isTraversalGroup`) keeps the children reachable, which is what a web `group` does, but only iOS announces the group's name on entry; Android Views announces nothing for it, confirmed with TalkBack 15 on 25 September 2026. Default to the non-merging form and merge deliberately. `region` with a name is closest to `paneTitle` on Android. Web `fieldset` / `legend`, `figure` / `figcaption` and `dl` all land here too: no native role exists, so the annotation is what to group and what label the group carries. In SwiftUI, `.combine` over a label and a `TextField` did worse than break editing: on iOS 26, inside a `List`, VoiceOver read only the label and the field was unreachable (device test 25 Sep 2026).

- **Appt:** [accessibility-group](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-group)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Delivery options group", "Standard button", "Express button", "end of Delivery options group"; the region's text "Two items, £2.70"
- **UIKit** (Partial): `accessibilityContainerType = .semanticGroup` + `accessibilityLabel` on the container; or `shouldGroupAccessibilityChildren` (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery options, Standard, Button" then "Express, Button" for `accessibilityContainerType = .semanticGroup` with a label
- **SwiftUI** (Partial): `.accessibilityElement(children: .contain)` keeps children as separate elements, `.combine` merges them into one, and hides a `TextField` from VoiceOver entirely; add `.accessibilityLabel()` either way (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Combined name" and nothing more for a label and `TextField` under `.accessibilityElement(children: .combine)` in a `List`; the field could not be reached
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery options, Standard, Button" then "Express, Button" for `.contain` plus a label, the group name spoken once on entry; "Basket summary" alone for `.combine` with a label, the children's text replaced
- **Android Views** (Partial): `setScreenReaderFocusable(true)` + `contentDescription` on the `ViewGroup` merges; a `ViewGroup` with a `contentDescription` announces nothing as focus enters its children (device test 25 Sep 2026); `setPaneTitle()` for a region is spoken once when the pane appears, not on entry (state)
  - Heard: Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Standard, button" and "Express, button" inside a `ViewGroup` with `contentDescription` "Delivery options"; the group was never mentioned
- **Jetpack Compose** (Partial): `Modifier.semantics { isTraversalGroup = true }` keeps children together without merging; `semantics(mergeDescendants = true) {}` merges; `paneTitle` for a region (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Standard, button", "Express, button" inside a row with `isTraversalGroup` and a `contentDescription`, the group name never spoken; "Two items, . £2.70" as one element for `mergeDescendants`; "Region with paneTitle" with the title unspoken on focus
- **React Native** (Partial): `accessible={true}` + `accessibilityLabel` to merge; `role="group"` and `"region"` accepted, no iOS trait (state)
- **Flutter** (Partial): `MergeSemantics` merges children; `Semantics(container: true, label:)` adds a node boundary and a label without merging, but nothing announces it as a group; `SemanticsRole.region` reaches only the web (state)

## `banner` / `navigation` / `main` / `contentinfo`

**Fidelity: None** - Mobile screen readers have no landmark rotor. Use headings for the same navigation benefit.

- **Appt:** [screen-skip](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-skip)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "end of main", "content information" at the foot of the page; the landmarks are reachable by the rotor
- **UIKit** (None): none; `UINavigationBar` and `UIToolbar` are announced by name, no landmark navigation (none)
- **SwiftUI** (None): none (none)
- **Android Views** (Weak): none; `setPaneTitle()` is the nearest thing (workaround)
- **Jetpack Compose** (Weak): none; `paneTitle` (workaround)
- **React Native** (None): `role="banner"`, `"navigation"`, `"main"`, `"contentinfo"` all accepted, no iOS trait; `accessibilityRole="toolbar"` is spoken as value text on iOS (state / none)
- **Flutter** (None): `SemanticsRole.main` / `.navigation` / `.complementary` / `.contentInfo` exist; neither mobile bridge reads them (none)

## `separator`

**Fidelity: None** - A visual divider should stay hidden; no platform announces one.

- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Before the rule", "horizontal separator", "After the rule"
- **UIKit** (None): none; VoiceOver skips `UIView` dividers with no label (none)
- **SwiftUI** (None): `Divider` is hidden from VoiceOver (none)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Before the rule" then "After the rule"; the `Divider` was silent
- **Android Views** (None): none; dividers are `importantForAccessibility = no` (none)
- **Jetpack Compose** (None): `HorizontalDivider` has no semantics (none)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Before the rule" then "After the rule"; the `HorizontalDivider` was silent
- **React Native** (None): `role="separator"` accepted, no `accessibilityRole` value (none)
- **Flutter** (None): none (none)

## `presentation` / `none`

**Fidelity: Exact** - On the web `presentation` removes the role but keeps the content; native has no role-only removal, so children must be kept reachable another way.

- **Appt:** [accessibility-focusable](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-focusable)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Not announced as a list", "Text after a presentational image"
- **UIKit** (Exact): `isAccessibilityElement = false` (state)
- **SwiftUI** (Exact): `.accessibilityHidden(true)` or `.accessibilityElement(children: .ignore)` (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Text after a presentational image"; the hidden image was silent
- **Android Views** (Exact): `importantForAccessibility = no` (state)
- **Jetpack Compose** (Exact): `clearAndSetSemantics {}` on a container to drop its own semantics (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Text after a presentational image"; the glyph under `clearAndSetSemantics {}` was silent
- **React Native** (Exact): `role="none"` / `accessibilityRole="none"`; `accessible={false}` (state)
- **Flutter** (Exact): `ExcludeSemantics`; `BlockSemantics` for overlays (state)
