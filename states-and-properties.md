# States and properties

21 ARIA states and properties that matter on mobile. Only 5 map exactly; 3 have no native equivalent at all. See `README.md` for the mechanism tags and fidelity scale.

## `aria-label`

**Fidelity: Exact** - On Android a `contentDescription` on a text element replaces its text, as `aria-label` does on the web. Native has no visually-hidden-text pattern; the label is the override, so annotate a single name override rather than a hide-and-reveal composition.

- **Appt:** [accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label)
- **UIKit:** `accessibilityLabel` (state)
- **SwiftUI:** `.accessibilityLabel()` (state)
- **Android Views:** `contentDescription` (state)
- **Jetpack Compose:** `semantics { contentDescription }` (state)
- **React Native:** `aria-label` / `accessibilityLabel` (state)
- **Flutter:** `Semantics(label:)`; iOS `accessibilityLabel`, Android `contentDescription` (state)

## `aria-labelledby`

**Fidelity: Weak** - iOS has no label reference that names an element. The SwiftUI pair improves VoiceOver navigation only, so you still build the label string yourself.

- **Appt:** [accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label)
- **UIKit:** none; concatenate into `accessibilityLabel` (workaround)
- **SwiftUI:** `.accessibilityLabeledPair()` pairs a label element with its content for navigation but does not name the content (iOS 14+); `LabeledContent` for an input and its label (ref)
- **Android Views:** `labelFor` / `setLabeledBy()` (ref)
- **Jetpack Compose:** none; Appt confirms there is no way to link a label to another composable and points to an open Google issue (none)
- **React Native:** `aria-labelledby` / `accessibilityLabelledBy`, Android only (ref)
- **Flutter:** none; no element reference exists, `traversalParentIdentifier` is reading order (none)

## `aria-describedby`

**Fidelity: Partial** - A hint describes the outcome of activating, is read after a pause, and users can switch hints off. On iOS, custom content is the closer semantic match: its importance level decides whether it is spoken or only reachable through the More Content rotor. Use high-importance custom content for help text. Error text has its own entry.

- **Appt:** [accessibility-hint](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-hint)
- **UIKit:** `accessibilityHint` (value); `AXCustomContent` through `accessibilityCustomContent` is the closer match (value)
- **SwiftUI:** `.accessibilityHint()` or `.accessibilityCustomContent(_:_:importance:)` (value)
- **Android Views:** none; append to `contentDescription` (workaround)
- **Jetpack Compose:** none; Appt's sample puts the hint in `semantics { contentDescription }`, which is read as part of the name, not after a pause (workaround)
- **React Native:** `accessibilityHint` (value)
- **Flutter:** `Semantics(hint:)`; iOS `accessibilityHint`, Android folds it into the content description (unverified); `tooltip:` is appended to the iOS label and becomes `setTooltipText()` on Android (value)

## `aria-hidden`

**Fidelity: Exact** - Compose renamed `invisibleToUser()` to `hideFromAccessibility()`; Appt's current sample uses the new name.

- **Appt:** [accessibility-focusable](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-focusable)
- **UIKit:** `isAccessibilityElement = false` for one element, `accessibilityElementsHidden = true` for a subtree (state)
- **SwiftUI:** `.accessibilityHidden(true)` (state)
- **Android Views:** `importantForAccessibility = no` / `noHideDescendants` (state)
- **Jetpack Compose:** `semantics { hideFromAccessibility() }`; `contentDescription = null` on an `Image` (state)
- **React Native:** `aria-hidden`; `accessibilityElementsHidden` on iOS, `importantForAccessibility` on Android (state)
- **Flutter:** `ExcludeSemantics` widget or `Semantics(excludeSemantics: true)`; `hidden` flag (state)

## `aria-expanded`

**Fidelity: Partial** - No iOS trait exists. Android models it as actions the user can perform, not a state they are told.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit:** `accessibilityValue = "Expanded"` / `"Collapsed"` (value)
- **SwiftUI:** `.accessibilityValue("Expanded")` (value)
- **Android Views:** `setStateDescription("Expanded")` (API 30, a compat extra before) + `ACTION_EXPAND` / `ACTION_COLLAPSE` (value + action)
- **Jetpack Compose:** `semantics { expand {} collapse {} }` + `stateDescription` (action + value)
- **React Native:** `aria-expanded` / `accessibilityState={{ expanded }}`; on iOS RN appends "expanded" / "collapsed" to the value string (state / value)
- **Flutter:** `Semantics(expanded:)` + `onExpand` / `onCollapse`; Android gets the expand / collapse actions, and `setExpandedState()` on API 36+; the iOS bridge ignores it (action / none)

## `aria-checked`

**Fidelity: Partial** - `mixed` maps to `ToggleableState.Indeterminate` on Compose and to `checked: "mixed"` in RN. On iOS 17+ the toggle button trait covers a mixed status, per Apple's docs; before that iOS has no mixed state. RN speaks "mixed" as value text on iOS.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit:** `.toggleButton` trait + `accessibilityValue` (iOS 17+); before that, value text `"checked"` (state / value)
- **SwiftUI:** `.accessibilityAddTraits(.isToggle)` + value (iOS 17+); `Toggle` does it natively (state)
- **Android Views:** `isCheckable` + `isChecked` on the node (state)
- **Jetpack Compose:** `Modifier.toggleable()` or `semantics { toggleableState }` (state)
- **React Native:** `aria-checked` / `accessibilityState={{ checked }}` (state)
- **Flutter:** `Semantics(checked:, mixed:)`; Android `CheckBox` class + `setChecked()`, mixed on API 36+; iOS gets the button trait plus a value string (state / value)

## `aria-selected`

**Fidelity: Exact**

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit:** `.selected` trait (state)
- **SwiftUI:** `.accessibilityAddTraits(.isSelected)` (state)
- **Android Views:** `isSelected` (state)
- **Jetpack Compose:** `Modifier.selectable()` or `semantics { selected }` (state)
- **React Native:** `aria-selected` / `accessibilityState={{ selected }}` (state)
- **Flutter:** `Semantics(selected:)`; iOS `.selected` trait, Android `setSelected()` (state)

## `aria-pressed`

**Fidelity: Partial** - No native platform separates pressed from checked; both land on the toggle machinery.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit:** `.toggleButton` trait + value `"On"` / `"Off"` (iOS 17+); before that, `.selected` (state)
- **SwiftUI:** `.isToggle` trait + value (iOS 17+) (state)
- **Android Views:** `isChecked` on a checkable node, or `stateDescription` (state / value)
- **Jetpack Compose:** `Modifier.toggleable(role = Role.Checkbox)`, which is what Material 3's `IconToggleButton` uses (state)
- **React Native:** `accessibilityRole="togglebutton"` + `accessibilityState={{ checked }}` (state)
- **Flutter:** `Semantics(toggled:)`; Android `Switch` class; iOS a hidden native `UISwitch` proxy (state)

## `aria-disabled`

**Fidelity: Exact** - Web `aria-disabled` keeps the element focusable; native disabled controls also stay in the reading order (VoiceOver reads "dimmed").

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit:** `.notEnabled` trait; `isEnabled = false` on controls (state)
- **SwiftUI:** `.disabled(true)`, which also blocks input; SwiftUI's trait set has no not-enabled trait (state)
- **Android Views:** `isEnabled = false` (state)
- **Jetpack Compose:** `semantics { disabled() }` (state)
- **React Native:** `aria-disabled` / `accessibilityState={{ disabled }}` (state)
- **Flutter:** `Semantics(enabled: false)`; iOS `.notEnabled`, Android `setEnabled(false)` (state)

## `aria-current`

**Fidelity: Partial** - Loses the token (`page`, `step`, `date`, `location`); nothing native distinguishes them.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit:** `.selected` trait for the current tab or page; otherwise value text (state / value)
- **SwiftUI:** `.isSelected` trait or value (state / value)
- **Android Views:** `isSelected` (state)
- **Jetpack Compose:** `semantics { selected }` (state)
- **React Native:** `accessibilityState={{ selected }}` (state)
- **Flutter:** `Semantics(selected:)` (state)

## `aria-busy`

**Fidelity: Weak**

- **UIKit:** none; `.updatesFrequently` trait or an announcement (workaround)
- **SwiftUI:** none; `.updatesFrequently` trait or an announcement (workaround)
- **Android Views:** none (workaround)
- **Jetpack Compose:** none (workaround)
- **React Native:** `aria-busy` / `accessibilityState={{ busy }}`; on iOS RN appends "busy" to the value string (state / value)
- **Flutter:** none; `SemanticsRole.loadingSpinner` exists but neither mobile bridge reads it (workaround)

## `aria-invalid` + `aria-errormessage`

**Fidelity: Partial** - Android is the only platform with a first-class invalid state. In Compose the `error` semantics import is easy to confuse with Kotlin's `error()`, which throws.

- **Appt:** [input-errors](https://github.com/appt-org/accessibility-code-examples/tree/main/input-errors)
- **UIKit:** none; put the error in the label, value or hint (workaround)
- **SwiftUI:** none; show a `Text` and post an announcement of the error (workaround)
- **Android Views:** `setError()` (API 21) + `setContentInvalid(true)` (API 19) on the node; `TextInputLayout.error` (state)
- **Jetpack Compose:** `semantics { error("...") }` + `TextField(isError = true)` (state)
- **React Native:** none; no error-message prop exists in the current docs or types (workaround)
- **Flutter:** `validationResult: SemanticsValidationResult.invalid` exists but neither mobile bridge reads it; put the error in the label or announce it (workaround)

## `aria-live` (+ `aria-atomic`, `aria-relevant`)

**Fidelity: Partial** - Android has real live regions. iOS is imperative: you announce the change yourself, so `atomic` and `relevant` mean nothing there. A Compose live region does not fire on a `text` change alone; Appt's workaround sets `contentDescription` to the same string.

- **Appt:** [accessibility-live-region](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-live-region)
- **UIKit:** none; `UIAccessibility.post(notification: .announcement)`; `accessibilitySpeechQueueAnnouncement` for polite (workaround)
- **SwiftUI:** `.updatesFrequently` trait for a focused element; otherwise `AccessibilityNotification.Announcement("...").post()` with `accessibilitySpeechAnnouncementPriority` `.high` / `.low` as the nearest thing to assertive / polite (iOS 17+); `accessibilitySpeechQueueAnnouncement` before that (workaround)
- **Android Views:** `setAccessibilityLiveRegion(POLITE / ASSERTIVE)` (state)
- **Jetpack Compose:** `semantics { liveRegion = LiveRegionMode.Polite }` (state)
- **React Native:** `aria-live` / `accessibilityLiveRegion`, Android only (state)
- **Flutter:** `Semantics(liveRegion: true)`; Android live region, polite only; iOS `.updatesFrequently` plus an announcement when the label changes; `SemanticsService.announce()` for one-off messages (state)

## `aria-modal`

**Fidelity: Partial** - Focus after the modal closes is the other half of this. iOS can place it: `@AccessibilityFocusState` in SwiftUI, a `.screenChanged` notification in UIKit. Compose has no reliable programmatic accessibility-focus placement (`FocusRequester` moves input focus only), so on Android point developers at `Dialog` / `AlertDialog` rather than naming a focus destination.

- **Appt:** [accessibility-modal](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-modal)
- **UIKit:** `accessibilityViewIsModal = true` (state)
- **SwiftUI:** `.accessibilityAddTraits(.isModal)`; presented sheets and alerts are modal already (state)
- **Android Views:** none; hide the background with `noHideDescendants` or use a `Dialog` window (workaround)
- **Jetpack Compose:** `Dialog` / `AlertDialog` trap focus; `paneTitle` on a custom pane names it but does not trap (workaround)
- **React Native:** `accessibilityViewIsModal`, iOS only (state)
- **Flutter:** `BlockSemantics` / `ModalBarrier` hide what is behind, as `showDialog` does; `scopesRoute` + `namesRoute` name the route (workaround)

## `aria-valuenow` / `valuemin` / `valuemax` / `valuetext`

**Fidelity: Partial** - iOS carries only the current value as text; min and max are not announced. `valuetext` becomes the iOS value string or Android `stateDescription`.

- **Appt:** [accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value)
- **UIKit:** `.adjustable` trait + `accessibilityValue` + `accessibilityIncrement()` / `Decrement()` (value + action)
- **SwiftUI:** `.accessibilityValue()` + `.accessibilityAdjustableAction {}` (value + action)
- **Android Views:** `setRangeInfo(RangeInfoCompat)` (state)
- **Jetpack Compose:** `Modifier.progressSemantics(value, range)` or `semantics { progressBarRangeInfo }`; `setProgress` action (state + action)
- **React Native:** `aria-valuenow` etc. / `accessibilityValue={{ min, max, now, text }}` (state)
- **Flutter:** `Semantics(value:, increasedValue:, decreasedValue:)` + `onIncrease` / `onDecrease`; iOS `.adjustable` + value string, Android `SeekBar` class, no range info (value + action)

## `aria-haspopup`

**Fidelity: Weak** - Put the outcome in the hint ("opens a menu"). iOS announces "Pop Up Button" only for system `Menu` / `UIMenu`, through a private trait. Use `accessibilityValue` for expanded / collapsed only when the trigger stays reachable after the popup opens.

- **UIKit:** none; say it in `accessibilityHint` (workaround)
- **SwiftUI:** none; hint (workaround)
- **Android Views:** `setCanOpenPopup(true)` (API 19) exists but probably makes no TalkBack announcement, so hint too (state / workaround)
- **Jetpack Compose:** none (workaround)
- **React Native:** none (workaround)
- **Flutter:** none; `SemanticsRole.comboBox` and `.menu` become a `Spinner` on Android, nothing on iOS (workaround)

## `aria-level` (with `role="heading"`)

**Fidelity: Partial** - Only SwiftUI carries a level. Android has no heading levels at all. Appt's Compose sample uses `clearAndSetSemantics { heading() }`, which drops the text; use `semantics` instead.

- **Appt:** [screen-headers](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-headers)
- **UIKit:** `.header` trait, no level (state)
- **SwiftUI:** `.accessibilityHeading(.h1)` for a level, `.isHeader` trait for a plain heading (state)
- **Android Views:** `setAccessibilityHeading(true)` (API 28, a compat extra before), no level (state)
- **Jetpack Compose:** `semantics { heading() }`, no level (state)
- **React Native:** `accessibilityRole="header"`, no level (state)
- **Flutter:** `Semantics(headingLevel:)`; iOS `.header` trait, Android `setHeading()` (API 28+); the level itself reaches only the web (state)

## `aria-posinset` / `aria-setsize`

**Fidelity: Weak** - TalkBack can announce "item 3 of 10"; VoiceOver does not announce position in custom lists.

- **UIKit:** none (none)
- **SwiftUI:** none (none)
- **Android Views:** `setCollectionInfo()` + `setCollectionItemInfo()` (state)
- **Jetpack Compose:** `semantics { collectionInfo; collectionItemInfo }` (state)
- **React Native:** none (none)
- **Flutter:** none explicit; the Android bridge sets collection info on scrollables itself (workaround)

## `aria-required`

**Fidelity: None**

- **UIKit:** none; add to the label (workaround)
- **SwiftUI:** none (workaround)
- **Android Views:** none known (workaround)
- **Jetpack Compose:** none (workaround)
- **React Native:** none (workaround)
- **Flutter:** `Semantics(isRequired:)` exists but neither mobile bridge reads it (workaround)

## `aria-roledescription`

**Fidelity: Weak**

- **UIKit:** none (none)
- **SwiftUI:** none (none)
- **Android Views:** `setRoleDescription()`, a compat extra that TalkBack reads; there is no framework API (state)
- **Jetpack Compose:** none; there is no role-description semantics property and `Role` is a closed set (none)
- **React Native:** none; `role` and `accessibilityRole` are both closed sets (none)
- **Flutter:** none (none)

## `aria-controls` / `aria-owns` / `aria-flowto`

**Fidelity: None** - Reading-order APIs are the nearest thing, and they are not relationships.

- **Appt:** [accessibility-order](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-order)
- **UIKit:** none; `accessibilityElements` sets reading order (workaround)
- **SwiftUI:** `.accessibilitySortPriority()` (workaround)
- **Android Views:** `accessibilityTraversalAfter` / `Before` (workaround)
- **Jetpack Compose:** `semantics { isTraversalGroup = true; traversalIndex }` (workaround)
- **React Native:** none (none)
- **Flutter:** `controlsNodes` exists but neither mobile bridge reads it; `sortKey: OrdinalSortKey()` for reading order (workaround)
