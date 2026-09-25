# Roles

23 entries covering the ARIA roles most likely to come up in a mobile annotation. Same layout and tags as `states-and-properties.md`; see `README.md` for the mechanism tags and fidelity scale. Appt's [accessibility-role](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-role) folder covers the concept generically (UIKit traits, Android `className` or role description, RN `accessibilityRole`) but does not list roles one by one.

How each platform carries a role:

- **UIKit** has `accessibilityTraits`, a small set of flags (`.button`, `.link`, `.header`, `.image`, `.adjustable`, `.searchField`, `.tabBar`, `.toggleButton`, and so on). Most ARIA roles have no trait; the role comes from using the matching system control, or is lost.
- **SwiftUI** uses the same traits through `.accessibilityAddTraits()`, plus a few role-shaped modifiers (`.accessibilityHeading()`, `.accessibilityRepresentation {}`). Its trait set also has `.isStaticText`, `.isSummaryElement`, `.isSearchField`, `.isTabBar`, `.isModal`, `.startsMediaSession`, `.allowsDirectInteraction` and `.causesPageTurn`; only the search field, tab bar and modal ones line up with anything in ARIA.
- **Android Views** reads the role from the node's `className`. Set it to the class of the nearest framework widget (`Button::class.java.name`) or fall back to `setRoleDescription()` for free text. `setCollectionInfo()`, `setHeading()` and `setLiveRegion()` carry the structural roles.
- **Jetpack Compose** has `Role`, a closed set: `Button`, `Checkbox`, `Switch`, `RadioButton`, `Tab`, `Image`, `DropdownList`, `ValuePicker`, `Carousel`. Nine in the current source; Appt lists the first eight and `Carousel` is the newest. Anything else is a semantics property (`heading()`, `collectionInfo`, `progressBarRangeInfo`, `paneTitle`) or nothing.
- **React Native** has `role` (web names, newer) and `accessibilityRole` (RN names, older). Both are closed sets: `role` accepts the full WAI-ARIA role list, `accessibilityRole` a list of 39 platform-flavoured names. On iOS only button, link, image, header, search, adjustable, switch, tab bar, text, summary, keyboard key and progress bar produce a UIKit trait. RN speaks a further set of roles as value text on iOS (checkbox, radio, tab, tablist, menu, combobox, spinbutton, alert, toolbar and a few more), and every other role does nothing there. The trait table is keyed by the old names, so `role="slider"` and `role="searchbox"` get no iOS trait where `accessibilityRole="adjustable"` and `"search"` do. The `role` value is given first where the two differ.
- **Flutter** has the most ARIA-shaped vocabulary of any platform here: a `SemanticsRole` enum of 33 values (tabs, tables, menus, dialogs, landmarks, tooltip, status, alert) plus flag properties (`button`, `link`, `header`, `image`, `textField`, `slider`, `checked`, `toggled`). But on 25 September 2026 the iOS bridge ignored `SemanticsRole` entirely and the Android bridge used it for six roles (progress bar, combo box, menu, list, radio group, menu item). Everything else the screen reader hears comes from the flags. The Flutter line gives the Dart API, then what each bridge makes of it.

## `button`

**Fidelity: Exact**

- **Appt:** [accessibility-role](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-role)
- **UIKit:** `.button` trait; `UIButton` sets it (state)
- **SwiftUI:** `Button`; `.accessibilityAddTraits(.isButton)` on anything else (state)
- **Android Views:** `className = Button::class.java.name` on the node; `Button` widget sets it (state)
- **Jetpack Compose:** `Modifier.clickable(role = Role.Button)` or `semantics { role = Role.Button }` (state)
- **React Native:** `role="button"` / `accessibilityRole="button"` (state)
- **Flutter:** `Semantics(button: true)`; iOS `.button`, Android `Button` class (state)

## `link`

**Fidelity: Partial** - Android has no link role for a standalone view. TalkBack announces "link" only for spans inside text.

- **Appt:** [accessibility-link](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-link)
- **UIKit:** `.link` trait; `UITextView` with `dataDetectorTypes` exposes inline links (state)
- **SwiftUI:** `Link`; `.accessibilityAddTraits(.isLink)`; the `link` attribute on an `AttributedString` for inline links (state)
- **Android Views:** none as a class; `setRoleDescription("Link")` or `URLSpan` in a `TextView` for inline links (value)
- **Jetpack Compose:** none in `Role`; `LinkAnnotation.Url` in an `AnnotatedString` for inline links (compose-ui 1.7.0+) (workaround)
- **React Native:** `role="link"` / `accessibilityRole="link"` (state)
- **Flutter:** `Semantics(link: true, linkUrl:)`; iOS `.link`; Android a `URLSpan` when `linkUrl` is set (state)

## `checkbox`

**Fidelity: Partial** - iOS has no checkbox role; VoiceOver never says "checkbox". Pair with the `aria-checked` entry.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit:** none as a trait; `.toggleButton` + value (iOS 17+), or `.button` + value `"checked"` (state / value)
- **SwiftUI:** `Toggle` with `.checkboxStyle` on macOS only; `.isToggle` trait + value on iOS (state / value)
- **Android Views:** `className = CheckBox::class.java.name` + `isCheckable` + `isChecked` (state)
- **Jetpack Compose:** `Modifier.toggleable(role = Role.Checkbox)` (state)
- **React Native:** `role="checkbox"` / `accessibilityRole="checkbox"` + `accessibilityState={{ checked }}`; no iOS trait, RN speaks "checkbox" as value text (state / value)
- **Flutter:** `Semantics(checked:)`; Android `CheckBox` class; iOS button trait + value string, no checkbox role (state / value)

## `radio` / `radiogroup`

**Fidelity: Partial** - iOS has no radio role or group container. Android and Compose have both.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit:** none; `.button` + `.selected` trait, group via `accessibilityContainerType` or a label prefix (workaround)
- **SwiftUI:** `Picker` with `.pickerStyle(.radioGroup)` on macOS only; `.isSelected` trait on iOS (workaround)
- **Android Views:** `className = RadioButton::class.java.name` + `isChecked`; `RadioGroup` widget for the group (state)
- **Jetpack Compose:** `Modifier.selectable(role = Role.RadioButton)`; `Modifier.selectableGroup()` on the parent (state)
- **React Native:** `role="radio"` / `accessibilityRole="radio"` + `accessibilityState={{ checked }}`; `role="radiogroup"` / `accessibilityRole="radiogroup"`; both spoken as value text on iOS (state / value)
- **Flutter:** `Semantics(checked:, inMutuallyExclusiveGroup: true)`; Android `RadioButton` class, `SemanticsRole.radioGroup` becomes `RadioGroup`; iOS button + selected, no group (state)

## `switch`

**Fidelity: Partial** - Custom iOS switches are announced as toggle buttons ("On" / "Off"), not switches.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit:** `UISwitch` announces "switch button" through a private trait, whose raw value RN hard-codes; custom views have only `.toggleButton` (iOS 17+) (state)
- **SwiftUI:** `Toggle` (state)
- **Android Views:** `className = Switch::class.java.name` + `isCheckable` + `isChecked` (state)
- **Jetpack Compose:** `Modifier.toggleable(role = Role.Switch)` (state)
- **React Native:** `role="switch"` / `accessibilityRole="switch"` + `accessibilityState={{ checked }}`; on iOS RN applies the private switch trait (state)
- **Flutter:** `Semantics(toggled:)`; Android `Switch` class; iOS a hidden native `UISwitch` proxy, so VoiceOver says switch (state)

## `textbox` / `searchbox`

**Fidelity: Partial** - Only iOS and RN distinguish search from a plain text field.

- **Appt:** [input-label](https://github.com/appt-org/accessibility-code-examples/tree/main/input-label)
- **UIKit:** `UITextField` / `UITextView` announce "text field"; `.searchField` trait for search (state)
- **SwiftUI:** `TextField`; `.searchable()` for search; `.isSearchField` trait (state)
- **Android Views:** `className = EditText::class.java.name`; `isEditable`; no search variant (state)
- **Jetpack Compose:** `BasicTextField` / `TextField` set `editableText` semantics; no search variant (state)
- **React Native:** `accessibilityRole="search"` for search (`role="searchbox"` gets no iOS trait); no `textbox` value, `TextInput` provides it (state)
- **Flutter:** `Semantics(textField: true)`, which `TextField` sets; Android `EditText`, iOS a text-input proxy object; `inputType: SemanticsInputType.search` reaches only the web (state)

## `combobox` / `listbox` / `option`

**Fidelity: Partial** - Only RN names all three. Native platforms model the trigger as a pop-up button or spinner and the options as selected rows.

- **UIKit:** none; `UIPickerView` or a presented list of `.button` rows; say "pop-up button" in a hint (workaround)
- **SwiftUI:** `Picker` with `.menu` style announces "pop-up button" (state)
- **Android Views:** `className = Spinner::class.java.name` for the trigger; `ListView` + `isSelected` items for the list (state)
- **Jetpack Compose:** `Role.DropdownList` on the trigger, as `ExposedDropdownMenuBox` does; `Modifier.selectable()` items in a `LazyColumn` (state)
- **React Native:** `role="combobox"` / `accessibilityRole="combobox"`, spoken as value text on iOS; `accessibilityRole="dropdownlist"` exists too; `role="option"` is accepted, `"listbox"` is not (state / value)
- **Flutter:** `SemanticsRole.comboBox`; Android `Spinner` class; iOS nothing (state / none)

## `slider`

**Fidelity: Exact** - Every platform has a swipe-to-adjust idiom. See the `aria-valuenow` entry for what the value string carries.

- **Appt:** [accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value)
- **UIKit:** `.adjustable` trait + `accessibilityValue` + `accessibilityIncrement()` / `Decrement()`; `UISlider` sets it (state + action)
- **SwiftUI:** `Slider`; `.accessibilityAdjustableAction {}` on anything else (state + action)
- **Android Views:** `className = SeekBar::class.java.name` + `setRangeInfo()` + `ACTION_SET_PROGRESS` (state + action)
- **Jetpack Compose:** `Slider`; `Modifier.progressSemantics(value, range)` + `semantics { setProgress {} }` (state + action)
- **React Native:** `accessibilityRole="adjustable"` (`role="slider"` gets no iOS trait) + `accessibilityValue={{ min, max, now }}` + `accessibilityActions` increment / decrement (state + action)
- **Flutter:** `Semantics(slider: true, value:)` + `onIncrease` / `onDecrease`; iOS `.adjustable`, Android `SeekBar` (state + action)

## `spinbutton`

**Fidelity: Partial** - Native platforms fold spinbutton into the same adjustable idiom as slider.

- **Appt:** [accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value)
- **UIKit:** `.adjustable` trait; `UIStepper` (state + action)
- **SwiftUI:** `Stepper`; `.accessibilityAdjustableAction {}` (state + action)
- **Android Views:** none; `NumberPicker` widget, or `setRangeInfo()` + role description (workaround)
- **Jetpack Compose:** `Role.ValuePicker`, which expects scroll events; `progressSemantics` + `setProgress` (state + action)
- **React Native:** `role="spinbutton"` / `accessibilityRole="spinbutton"`; spoken as value text on iOS, no trait (state / value)
- **Flutter:** `SemanticsRole.spinButton` exists but does nothing on mobile; use the slider machinery (workaround)

## `progressbar`

**Fidelity: Exact** - Indeterminate is expressible everywhere except UIKit, which has no flag for it.

- **Appt:** [accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value)
- **UIKit:** `UIProgressView` announces "progress indicator"; `.updatesFrequently` trait + value for custom (state / value)
- **SwiftUI:** `ProgressView` (state)
- **Android Views:** `className = ProgressBar::class.java.name` + `setRangeInfo()` (state)
- **Jetpack Compose:** `Modifier.progressSemantics(value)`; `progressSemantics()` with no value for indeterminate (state)
- **React Native:** `role="progressbar"` / `accessibilityRole="progressbar"` + `accessibilityValue`; on iOS this is the updates-frequently trait plus "progress bar" as value text (state / value)
- **Flutter:** `SemanticsRole.progressBar`; Android `ProgressBar` class; iOS the value string only (state / value)

## `heading`

**Fidelity: Exact** - Levels are covered in the `aria-level` entry; only SwiftUI has them.

- **Appt:** [screen-headers](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-headers)
- **UIKit:** `.header` trait (state)
- **SwiftUI:** `.accessibilityHeading(.h1)` or `.accessibilityAddTraits(.isHeader)` (state)
- **Android Views:** `setAccessibilityHeading(true)` (state)
- **Jetpack Compose:** `semantics { heading() }` (state)
- **React Native:** `role="heading"` / `accessibilityRole="header"` (state)
- **Flutter:** `Semantics(header: true)` or `headingLevel:`; iOS `.header`, Android `setHeading()` (state)

## `img`

**Fidelity: Exact** - Decorative images: iOS `isAccessibilityElement = false`, Compose `contentDescription = null`, RN omit the role and label.

- **Appt:** [accessibility-role](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-role)
- **UIKit:** `.image` trait; `UIImageView` sets it (state)
- **SwiftUI:** `Image`; `.accessibilityAddTraits(.isImage)` (state)
- **Android Views:** `className = ImageView::class.java.name` (state)
- **Jetpack Compose:** `Image(contentDescription = ...)` or `semantics { role = Role.Image }` (state)
- **React Native:** `role="img"` / `accessibilityRole="image"` (state)
- **Flutter:** `Semantics(image: true)`; iOS `.image`, Android `ImageView` class (state)

## `list` / `listitem`

**Fidelity: Partial** - TalkBack announces "list, 10 items" and "in list"; VoiceOver has no list announcement. Neither platform distinguishes ordered from unordered: sequence comes only from reading order and the item index.

- **Appt:** [element-position](https://github.com/appt-org/accessibility-code-examples/tree/main/element-position)
- **UIKit:** none; `UITableView` and `UICollectionView` give container semantics, VoiceOver never says "list" (workaround)
- **SwiftUI:** `List` (workaround)
- **Android Views:** `className = ListView::class.java.name` / `RecyclerView`; `setCollectionInfo()` on the container, `setCollectionItemInfo()` on rows (state)
- **Jetpack Compose:** `LazyColumn` sets `collectionInfo`; `semantics { collectionInfo; collectionItemInfo }` on custom (state)
- **React Native:** `role="list"` / `accessibilityRole="list"` and `role="listitem"`, Android only; nothing on iOS (state)
- **Flutter:** `SemanticsRole.list` / `.listItem`; Android `ListView` class, and scrollables get collection info from the bridge anyway; iOS nothing (state / none)

## `table` / `grid` / `row` / `cell`

**Fidelity: Partial** - Only Android and Compose carry row and column position. No platform carries a cell-to-header association, so `scope` and `headers` are lost; a genuine WCAG 1.3.1 parity loss worth flagging in annotations. RN accepts the roles but does nothing with them on iOS.

- **UIKit:** none; `UICollectionView` container (workaround)
- **SwiftUI:** `Table` on macOS only; `Grid` has no semantics (workaround)
- **Android Views:** `className = GridView::class.java.name`; `setCollectionInfo(rows, cols)` + `setCollectionItemInfo(row, col, heading)` (state)
- **Jetpack Compose:** `LazyVerticalGrid` sets `collectionInfo`; `collectionItemInfo` for cells (state)
- **React Native:** `role="grid"` / `accessibilityRole="grid"` adds in-grid and out-of-grid announcements on Android; `role="table"`, `"row"`, `"cell"` accepted, no iOS trait (state)
- **Flutter:** `SemanticsRole.table` / `.row` / `.cell` / `.columnHeader` exist; neither mobile bridge reads them (none)

## `tablist` / `tab` / `tabpanel`

**Fidelity: Partial** - `tabpanel` has no native equivalent anywhere.

- **UIKit:** `.tabBar` trait on any element that represents an ordered list of tabs (iOS 10+); `UITabBar` items announce "tab, 1 of 3" + `.selected` (state)
- **SwiftUI:** `TabView`; `.isTabBar` trait on custom containers (iOS 17+) (state)
- **Android Views:** `className = TabWidget::class.java.name` or `TabLayout`; items use `isSelected` (state)
- **Jetpack Compose:** `Modifier.selectable(role = Role.Tab)`; `Tab` composable sets it; `selectableGroup()` on the row (state)
- **React Native:** `accessibilityRole="tabbar"` maps to the iOS tab bar trait; `role="tablist"` / `accessibilityRole="tablist"` and `role="tab"` / `accessibilityRole="tab"` + `accessibilityState={{ selected }}` are spoken as value text on iOS; `role="tabpanel"` is accepted and does nothing (state / value)
- **Flutter:** `SemanticsRole.tabBar` / `.tab` / `.tabPanel` exist; neither mobile bridge reads them; `selected` marks the active tab (workaround)

## `menu` / `menuitem`

**Fidelity: Partial** - System menus are fine; custom menus lose the role on iOS and Android Views.

- **UIKit:** `UIMenu` announces "pop-up button" then a list; custom `.button` rows in a `accessibilityContainerType` group (workaround)
- **SwiftUI:** `Menu`; no trait for custom (state)
- **Android Views:** `PopupMenu` widget; no class for custom menus (workaround)
- **Jetpack Compose:** `Role.DropdownList` on an `ExposedDropdownMenuBox` anchor; `DropdownMenuItem` is `Role.Button`, its checkbox and radio variants `Role.Checkbox` / `Role.RadioButton`; `DropdownMenu` itself sets no role (state)
- **React Native:** `role="menu"` / `accessibilityRole="menu"`; `role="menuitem"` / `accessibilityRole="menuitem"`; `menubar` too; all spoken as value text on iOS (state / value)
- **Flutter:** `SemanticsRole.menu` / `.menuItem` (+ checkbox and radio variants); Android `Spinner` and `MenuItem` classes; iOS nothing (state / none)

## `dialog` / `alertdialog`

**Fidelity: Partial** - Only `alertdialog` has a spoken role natively ("alert" on iOS). See the `aria-modal` entry for focus containment and for where focus lands after close, which is reliable on iOS and not in Compose.

- **Appt:** [accessibility-dialog](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-dialog)
- **UIKit:** `UIAlertController` announces "alert"; custom views use `accessibilityViewIsModal` + `.screenChanged` notification (state)
- **SwiftUI:** `.alert()` / `.confirmationDialog()` / `.sheet()`; `.isModal` trait on a custom view (state)
- **Android Views:** `AlertDialog` / `DialogFragment`, which set `className = AlertDialog`; `setPaneTitle()` (API 28, a compat extra before) on custom (state)
- **Jetpack Compose:** `AlertDialog` / `Dialog`; `Modifier.semantics { paneTitle = "..." }` for custom (state)
- **React Native:** `role="dialog"` / `"alertdialog"`, no iOS trait; `accessibilityRole` has only `"alert"`, spoken as value text on iOS; `Modal` component, `accessibilityViewIsModal` on iOS (state / value)
- **Flutter:** `SemanticsRole.dialog` / `.alertDialog` exist; neither mobile bridge reads them; `showDialog` sets `scopesRoute` + `namesRoute`, which announce the route name (workaround)

## `alert` / `status`

**Fidelity: Partial** - These roles are implicit live regions. Android has real ones; iOS is announce-it-yourself.

- **Appt:** [accessibility-announcement](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-announcement)
- **UIKit:** none; `UIAccessibility.post(notification: .announcement)` (workaround)
- **SwiftUI:** `AccessibilityNotification.Announcement("...").post()` (iOS 17+), with `accessibilitySpeechAnnouncementPriority` `.high` for alert and `.low` for status (workaround)
- **Android Views:** `setAccessibilityLiveRegion(ASSERTIVE)` for alert, `POLITE` for status; `announceForAccessibility()` (state)
- **Jetpack Compose:** `semantics { liveRegion = LiveRegionMode.Assertive }` / `.Polite` (state)
- **React Native:** `role="alert"` / `accessibilityRole="alert"`, spoken as "alert" value text on iOS; `role="status"` accepted, nothing on iOS; `accessibilityLiveRegion` Android only; `AccessibilityInfo.announceForAccessibility()` (state / workaround)
- **Flutter:** `SemanticsRole.alert` / `.status` exist; neither mobile bridge reads them; `liveRegion: true` (polite only) or `SemanticsService.announce()` (workaround)

## `tooltip`

**Fidelity: Weak** - Mobile screen readers have no tooltip concept. Put the text in the hint or the label.

- **UIKit:** none; `UIToolTipInteraction` (iOS 15+, iPadOS pointer only); use `accessibilityHint` (workaround)
- **SwiftUI:** `.help()`, macOS only; use `.accessibilityHint()` (workaround)
- **Android Views:** `TooltipCompat.setTooltipText()` on long press; TalkBack does not read it automatically (workaround)
- **Jetpack Compose:** `TooltipBox` / `PlainTooltip`; no semantics role (workaround)
- **React Native:** `role="tooltip"` accepted, no iOS trait; `accessibilityHint` (workaround)
- **Flutter:** `Semantics(tooltip:)`, which the `Tooltip` widget sets; appended to the iOS label, `setTooltipText()` on Android (API 28+) (value)

## `group` / `region`

**Fidelity: Partial** - Native grouping merges children into one focus stop, which web `group` does not do. `region` with a name is closest to `paneTitle` on Android. Web `fieldset` / `legend`, `figure` / `figcaption` and `dl` all land here too: no native role exists, so the annotation is what to group and what label the group carries. In SwiftUI, `.combine` can break text-field editing; test before adopting.

- **Appt:** [accessibility-group](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-group)
- **UIKit:** `accessibilityContainerType = .semanticGroup` + `accessibilityLabel` on the container; or `shouldGroupAccessibilityChildren` (state)
- **SwiftUI:** `.accessibilityElement(children: .contain)` keeps children as separate elements, `.combine` merges them into one; add `.accessibilityLabel()` either way (state)
- **Android Views:** `setScreenReaderFocusable(true)` + `contentDescription` on the `ViewGroup`, or `setPaneTitle()` for a region (state)
- **Jetpack Compose:** `Modifier.semantics(mergeDescendants = true) {}` for a group; `paneTitle` for a region (state)
- **React Native:** `accessible={true}` + `accessibilityLabel` to merge; `role="group"` and `"region"` accepted, no iOS trait (state)
- **Flutter:** `MergeSemantics` merges children; `Semantics(container: true)` groups without merging; `SemanticsRole.region` reaches only the web (state)

## `banner` / `navigation` / `main` / `contentinfo`

**Fidelity: None** - Mobile screen readers have no landmark rotor. Use headings for the same navigation benefit.

- **Appt:** [screen-skip](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-skip)
- **UIKit:** none; `UINavigationBar` and `UIToolbar` are announced by name, no landmark navigation (none)
- **SwiftUI:** none (none)
- **Android Views:** none; `setPaneTitle()` is the nearest thing (workaround)
- **Jetpack Compose:** none; `paneTitle` (workaround)
- **React Native:** `role="banner"`, `"navigation"`, `"main"`, `"contentinfo"` all accepted, no iOS trait; `accessibilityRole="toolbar"` is spoken as value text on iOS (state / value)
- **Flutter:** `SemanticsRole.main` / `.navigation` / `.complementary` / `.contentInfo` exist; neither mobile bridge reads them (none)

## `separator`

**Fidelity: None** - A visual divider should stay hidden; no platform announces one.

- **UIKit:** none; VoiceOver skips `UIView` dividers with no label (none)
- **SwiftUI:** `Divider` is hidden from VoiceOver (none)
- **Android Views:** none; dividers are `importantForAccessibility = no` (none)
- **Jetpack Compose:** `HorizontalDivider` has no semantics (none)
- **React Native:** `role="separator"` accepted, no `accessibilityRole` value (none)
- **Flutter:** none (none)

## `presentation` / `none`

**Fidelity: Exact** - On the web `presentation` removes the role but keeps the content; native has no role-only removal, so children must be kept reachable another way.

- **Appt:** [accessibility-focusable](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-focusable)
- **UIKit:** `isAccessibilityElement = false` (state)
- **SwiftUI:** `.accessibilityHidden(true)` or `.accessibilityElement(children: .ignore)` (state)
- **Android Views:** `importantForAccessibility = no` (state)
- **Jetpack Compose:** `clearAndSetSemantics {}` on a container to drop its own semantics (state)
- **React Native:** `role="none"` / `accessibilityRole="none"`; `accessible={false}` (state)
- **Flutter:** `ExcludeSemantics`; `BlockSemantics` for overlays (state)
