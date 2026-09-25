# States and properties

21 ARIA states and properties that matter on mobile. Only 4 map exactly on every platform; 6 rate None because at least one platform has nothing. Each platform line carries its own rating and the entry rating is the worst of them. See `README.md` for the mechanism tags and fidelity scale.

## `aria-label`

**Fidelity: Exact** - On Android Views a `contentDescription` on a text element replaces its text, as `aria-label` does on the web. In Compose it does not: a merged node speaks the description and then the children's text (heard on a Pixel 9a with TalkBack 17, 25 Sep 2026), so use `clearAndSetSemantics` for an override. Native has no visually-hidden-text pattern; the label is the override, so annotate a single name override rather than a hide-and-reveal composition.

- **Appt:** [accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label)
- **Web, heard:** Safari on macOS with VoiceOver, 25 Sep 2026: "Search, button"
- **UIKit** (Exact): `accessibilityLabel` (state)
- **SwiftUI** (Exact): `.accessibilityLabel()` (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Search, button"
- **Android Views** (Exact): `contentDescription` (state)
- **Jetpack Compose** (Exact): `clearAndSetSemantics { contentDescription }` to replace the name; plain `semantics { contentDescription }` on a merged node is spoken in addition to the children's text (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Search, magnifying glass, button" with `semantics { contentDescription }` on an icon button whose child text was the emoji; "Search, button" with `clearAndSetSemantics`
- **React Native** (Exact): `aria-label` / `accessibilityLabel` (state)
- **Flutter** (Exact): `Semantics(label:)`; iOS `accessibilityLabel`, Android `contentDescription` (state)

## `aria-labelledby`

**Fidelity: None** - UIKit has no label reference, so you build the label string yourself. SwiftUI's labelled pair does name the content: on an iPhone 16e with iOS 26 (25 Sep 2026) the paired field was spoken as "Postcode, text field", the same as Android Views' `labelFor` and the web.

- **Appt:** [accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label)
- **Web, heard:** Safari on macOS with VoiceOver, 25 Sep 2026: "Postcode, Postcode, edit text"
- **UIKit** (Weak): none; concatenate into `accessibilityLabel` (workaround)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Postcode, text field, double tap to edit" with the label written into `accessibilityLabel`
- **SwiftUI** (Exact): `.accessibilityLabeledPair()` (iOS 14+), which names the content from the label; `LabeledContent` for an input and its label (ref)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Postcode, text field" for the `accessibilityLabeledPair` content; "Postcode, labelled content, text field, double tap to edit" for `LabeledContent` whose label text was "Postcode (LabeledContent)"
- **Android Views** (Exact): `labelFor` / `setLabeledBy()` (ref)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Postcode, edit box for Postcode, double tap to edit text, double tap and hold to long press, actions available" with `labelFor`
- **Jetpack Compose** (None): none; Appt confirms there is no way to link a label to another composable and points to an open Google issue (none)
- **React Native** (None): `aria-labelledby` / `accessibilityLabelledBy`, Android only (ref / none)
- **Flutter** (None): none; no element reference exists, `traversalParentIdentifier` is reading order (none)

## `aria-describedby`

**Fidelity: Weak** - A hint describes the outcome of activating, is read after a pause, and users can switch hints off. On iOS, custom content is the closer semantic match: its importance level decides whether it is spoken or only reachable through the More Content rotor. Use high-importance custom content for help text. Error text has its own entry.

- **Appt:** [accessibility-hint](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-hint)
- **Web, heard:** Safari on macOS with VoiceOver, 25 Sep 2026: "Open report, opens in a new window, button"
- **UIKit** (Partial): `accessibilityHint` (value); `AXCustomContent` through `accessibilityCustomContent` is the closer match (value)
- **SwiftUI** (Partial): `.accessibilityHint()` or `.accessibilityCustomContent(_:_:importance:)` (value)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Open report, hint, button, opens in a new window" with `accessibilityHint`, the hint after the role and a pause; "Open report, custom content, note, opens in a new window, button" with `accessibilityCustomContent("Note", ..., importance: .high)`, inline before the role. The words "hint" and "custom content" were part of the buttons' own labels
- **Android Views** (Weak): none; append to `contentDescription` (workaround)
- **Jetpack Compose** (Weak): none; Appt's sample puts the hint in `semantics { contentDescription }`, which is read as part of the name, not after a pause (workaround)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Open report, opens in a new window, open report, button, double tap to activate" for a button with the hint appended to `contentDescription`; the description was spoken, then the child text again
- **React Native** (Partial): `accessibilityHint` (value)
- **Flutter** (Partial): `Semantics(hint:)`; iOS `accessibilityHint`, Android joins value, label and hint with commas into the content description, in that order; `tooltip:` is appended to the iOS label and becomes `setTooltipText()` on Android (value)

## `aria-hidden`

**Fidelity: Exact** - Compose renamed `invisibleToUser()` to `hideFromAccessibility()`; Appt's current sample uses the new name.

- **Appt:** [accessibility-focusable](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-focusable)
- **Web, heard:** Safari on macOS with VoiceOver, 25 Sep 2026: "Featured item"; the star was skipped
- **UIKit** (Exact): `isAccessibilityElement = false` for one element, `accessibilityElementsHidden = true` for a subtree (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: nothing; the image view with `isAccessibilityElement = false` was not focusable and was skipped
- **SwiftUI** (Exact): `.accessibilityHidden(true)` (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Featured item"; the star with `accessibilityHidden(true)` was skipped
- **Android Views** (Exact): `importantForAccessibility = no` / `noHideDescendants` (state)
- **Jetpack Compose** (Exact): `semantics { hideFromAccessibility() }`; `contentDescription = null` on an `Image` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Featured item"; the star with `hideFromAccessibility()` was skipped
- **React Native** (Exact): `aria-hidden`; `accessibilityElementsHidden` on iOS, `importantForAccessibility` on Android (state)
- **Flutter** (Exact): `ExcludeSemantics` widget or `Semantics(excludeSemantics: true)`; `hidden` flag (state)

## `aria-expanded`

**Fidelity: None** - No iOS trait exists. Android models it as actions the user can perform, not a state they are told.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit** (Partial): `accessibilityValue = "Expanded"` / `"Collapsed"` (value)
- **SwiftUI** (Partial): `.accessibilityValue("Expanded")` (value)
- **Android Views** (Partial): `setStateDescription("Expanded")` (API 30, a compat extra before) + `ACTION_EXPAND` / `ACTION_COLLAPSE` (value + action)
- **Jetpack Compose** (Partial): `semantics { expand {} collapse {} }` + `stateDescription` (action + value)
- **React Native** (Partial): `aria-expanded` / `accessibilityState={{ expanded }}`; on iOS RN appends "expanded" / "collapsed" to the value string (state / value)
- **Flutter** (None): `Semantics(expanded:)` + `onExpand` / `onCollapse`; Android gets the expand / collapse actions, and `setExpandedState()` on API 36+; the iOS bridge ignores it (action / none)

## `aria-checked`

**Fidelity: Weak** - `mixed` maps to `ToggleableState.Indeterminate` on Compose and to `checked: "mixed"` in RN. On iOS 17+ the toggle button trait covers a mixed status, per Apple's docs; before that iOS has no mixed state. RN speaks "mixed" as value text on iOS.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit** (Partial): `.toggleButton` trait + `accessibilityValue` (iOS 17+); before that, value text `"checked"` (state / value)
- **SwiftUI** (Partial): `.accessibilityAddTraits(.isToggle)` + value (iOS 17+); `Toggle` does it natively (state)
- **Android Views** (Exact): `isCheckable` + `isChecked` on the node (state)
- **Jetpack Compose** (Exact): `Modifier.toggleable()` or `semantics { toggleableState }` (state)
- **React Native** (Partial): `aria-checked` / `accessibilityState={{ checked }}` (state)
- **Flutter** (Weak): `Semantics(checked:, mixed:)`; Android `CheckBox` class + `setChecked()`, mixed on API 36+; iOS gets the button trait plus a value of "1" / "0", which VoiceOver reads out literally as "Agree to terms, 1, button" (device test 25 Sep 2026 on a UIKit re-creation of that tree), and nothing for a radio (state / value)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Agree to terms, 1, button", then "Agree to terms, 0" on activation, for a UIKit re-creation of the tree Flutter's bridge builds

## `aria-selected`

**Fidelity: Exact**

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit** (Exact): `.selected` trait (state)
- **SwiftUI** (Exact): `.accessibilityAddTraits(.isSelected)` (state)
- **Android Views** (Exact): `isSelected` (state)
- **Jetpack Compose** (Exact): `Modifier.selectable()` or `semantics { selected }` (state)
- **React Native** (Exact): `aria-selected` / `accessibilityState={{ selected }}` (state)
- **Flutter** (Exact): `Semantics(selected:)`; iOS `.selected` trait, Android `setSelected()` (state)

## `aria-pressed`

**Fidelity: Partial** - No native platform separates pressed from checked; both land on the toggle machinery.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit** (Partial): `.toggleButton` trait + value `"On"` / `"Off"` (iOS 17+); before that, `.selected` (state)
- **SwiftUI** (Partial): `.isToggle` trait + value (iOS 17+) (state)
- **Android Views** (Partial): `isChecked` on a checkable node, or `stateDescription` (state / value)
- **Jetpack Compose** (Partial): `Modifier.toggleable(role = Role.Checkbox)`, which is what Material 3's `IconToggleButton` uses (state)
- **React Native** (Partial): `accessibilityRole="togglebutton"` + `accessibilityState={{ checked }}` (state)
- **Flutter** (Partial): `Semantics(toggled:)`; Android `Switch` class; iOS a hidden native `UISwitch` proxy (state)

## `aria-disabled`

**Fidelity: Exact** - Web `aria-disabled` keeps the element focusable; native disabled controls also stay in the reading order (VoiceOver reads "dimmed").

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit** (Exact): `.notEnabled` trait; `isEnabled = false` on controls (state)
- **SwiftUI** (Exact): `.disabled(true)`, which also blocks input; SwiftUI's trait set has no not-enabled trait (state)
- **Android Views** (Exact): `isEnabled = false` (state)
- **Jetpack Compose** (Exact): `semantics { disabled() }` (state)
- **React Native** (Exact): `aria-disabled` / `accessibilityState={{ disabled }}` (state)
- **Flutter** (Exact): `Semantics(enabled: false)`; iOS `.notEnabled`, Android `setEnabled(false)` (state)

## `aria-current`

**Fidelity: Partial** - Loses the token (`page`, `step`, `date`, `location`); nothing native distinguishes them.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **UIKit** (Partial): `.selected` trait for the current tab or page; otherwise value text (state / value)
- **SwiftUI** (Partial): `.isSelected` trait or value (state / value)
- **Android Views** (Partial): `isSelected` (state)
- **Jetpack Compose** (Partial): `semantics { selected }` (state)
- **React Native** (Partial): `accessibilityState={{ selected }}` (state)
- **Flutter** (Partial): `Semantics(selected:)` (state)

## `aria-busy`

**Fidelity: Weak**

- **UIKit** (Weak): none; `.updatesFrequently` trait or an announcement (workaround)
- **SwiftUI** (Weak): none; `.updatesFrequently` trait or an announcement (workaround)
- **Android Views** (Weak): none (workaround)
- **Jetpack Compose** (Weak): none (workaround)
- **React Native** (Partial): `aria-busy` / `accessibilityState={{ busy }}`; on iOS RN appends "busy" to the value string (state / value)
- **Flutter** (Weak): none; `SemanticsRole.loadingSpinner` exists but neither mobile bridge reads it (workaround)

## `aria-invalid` + `aria-errormessage`

**Fidelity: Weak** - Android is the only platform with a first-class invalid state. In Compose the `error` semantics import is easy to confuse with Kotlin's `error()`, which throws.

- **Appt:** [input-errors](https://github.com/appt-org/accessibility-code-examples/tree/main/input-errors)
- **UIKit** (Weak): none; put the error in the label, value or hint (workaround)
- **SwiftUI** (Weak): none; show a `Text` and post an announcement of the error (workaround)
- **Android Views** (Exact): `setError()` (API 21) + `setContentInvalid(true)` (API 19) on the node; `TextInputLayout.error` (state)
- **Jetpack Compose** (Exact): `semantics { error("...") }` + `TextField(isError = true)` (state)
- **React Native** (Weak): none; no error-message prop exists in the current docs or types (workaround)
- **Flutter** (Weak): `validationResult: SemanticsValidationResult.invalid` exists but neither mobile bridge reads it; put the error in the label or announce it (workaround)

## `aria-live` (+ `aria-atomic`, `aria-relevant`)

**Fidelity: Weak** - Android has real live regions. iOS is imperative: you announce the change yourself, so `atomic` and `relevant` mean nothing there. A Compose live region does not fire on a `text` change alone; Appt's workaround sets `contentDescription` to the same string.

- **Appt:** [accessibility-live-region](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-live-region)
- **UIKit** (Weak): none; `UIAccessibility.post(notification: .announcement)`; `accessibilitySpeechQueueAnnouncement` for polite (workaround)
- **SwiftUI** (Weak): `.updatesFrequently` trait for a focused element; otherwise `AccessibilityNotification.Announcement("...").post()` with `accessibilitySpeechAnnouncementPriority` `.high` / `.low` as the nearest thing to assertive / polite (iOS 17+); `accessibilitySpeechQueueAnnouncement` before that (workaround)
- **Android Views** (Exact): `setAccessibilityLiveRegion(POLITE / ASSERTIVE)` (state)
- **Jetpack Compose** (Exact): `semantics { liveRegion = LiveRegionMode.Polite }` (state)
- **React Native** (Weak): `aria-live` / `accessibilityLiveRegion`, Android only (state / none)
- **Flutter** (Weak): `Semantics(liveRegion: true)`; Android live region, polite only; iOS `.updatesFrequently` plus an announcement when the label changes; `SemanticsService.sendAnnouncement()` for one-off messages (`announce()` is deprecated since 3.35, and Google deprecates announcement events on Android) (state / workaround)

## `aria-modal`

**Fidelity: Weak** - Focus after the modal closes is the other half of this. iOS can place it: `@AccessibilityFocusState` in SwiftUI, a `.screenChanged` notification in UIKit. Compose has no reliable programmatic accessibility-focus placement (`FocusRequester` moves input focus only), so on Android point developers at `Dialog` / `AlertDialog` rather than naming a focus destination.

- **Appt:** [accessibility-modal](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-modal)
- **UIKit** (Exact): `accessibilityViewIsModal = true` (state)
- **SwiftUI** (Exact): `.accessibilityAddTraits(.isModal)`; presented sheets and alerts are modal already (state)
- **Android Views** (Weak): none; hide the background with `noHideDescendants` or use a `Dialog` window (workaround)
- **Jetpack Compose** (Weak): `Dialog` / `AlertDialog` trap focus; `paneTitle` on a custom pane names it but does not trap (workaround)
- **React Native** (Weak): `accessibilityViewIsModal`, iOS only (state / none)
- **Flutter** (Weak): `BlockSemantics` / `ModalBarrier` hide what is behind, as `showDialog` does; `scopesRoute` + `namesRoute` name the route (workaround)

## `aria-valuenow` / `valuemin` / `valuemax` / `valuetext`

**Fidelity: Partial** - iOS carries only the current value as text; min and max are not announced. `valuetext` becomes the iOS value string or Android `stateDescription`.

- **Appt:** [accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value)
- **UIKit** (Partial): `.adjustable` trait + `accessibilityValue` + `accessibilityIncrement()` / `Decrement()` (value + action)
- **SwiftUI** (Partial): `.accessibilityValue()` + `.accessibilityAdjustableAction {}` (value + action)
- **Android Views** (Exact): `setRangeInfo(RangeInfoCompat)` (state)
- **Jetpack Compose** (Exact): `Modifier.progressSemantics(value, range)` or `semantics { progressBarRangeInfo }`; `setProgress` action (state + action)
- **React Native** (Partial): `aria-valuenow` etc. / `accessibilityValue={{ min, max, now, text }}` (state)
- **Flutter** (Partial): `Semantics(value:, increasedValue:, decreasedValue:)` + `onIncrease` / `onDecrease`; iOS `.adjustable` + value string, Android `SeekBar` class, no range info (value + action)

## `aria-haspopup`

**Fidelity: Weak** - Put the outcome in the hint ("opens a menu"). iOS announces "Pop Up Button" only for system `Menu` / `UIMenu`, through a private trait. Use `accessibilityValue` for expanded / collapsed only when the trigger stays reachable after the popup opens.

- **UIKit** (Weak): none; say it in `accessibilityHint` (workaround)
- **SwiftUI** (Weak): none; hint (workaround)
- **Android Views** (Weak): `setCanOpenPopup(true)` (API 19) exists but TalkBack 15 announces nothing for it (device test 25 Sep 2026), so hint (state / workaround)
  - Heard: Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Filters, button" then "Double-tap to activate" for a button with `setCanOpenPopup(true)`, identical to a plain button
- **Jetpack Compose** (Weak): none (workaround)
- **React Native** (Weak): none (workaround)
- **Flutter** (Weak): none; `SemanticsRole.comboBox` and `.menu` become a `Spinner` on Android, nothing on iOS (workaround)

## `aria-level` (with `role="heading"`)

**Fidelity: Partial** - Only SwiftUI carries a level. Android has no heading levels at all. Appt's Compose sample uses `clearAndSetSemantics { heading() }`, which drops the text; use `semantics` instead.

- **Appt:** [screen-headers](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-headers)
- **UIKit** (Partial): `.header` trait, no level (state)
- **SwiftUI** (Exact): `.accessibilityHeading(.h1)` for a level, `.isHeader` trait for a plain heading (state)
- **Android Views** (Partial): `setAccessibilityHeading(true)` (API 28, a compat extra before), no level (state)
- **Jetpack Compose** (Partial): `semantics { heading() }`, no level (state)
- **React Native** (Partial): `accessibilityRole="header"`, no level (state)
- **Flutter** (Partial): `Semantics(headingLevel:)`; iOS `.header` trait, Android `setHeading()` (API 28+); the level itself reaches only the web (state)

## `aria-posinset` / `aria-setsize`

**Fidelity: None** - TalkBack can announce "item 3 of 10"; VoiceOver does not announce position in custom lists.

- **UIKit** (None): none (none)
- **SwiftUI** (None): none (none)
- **Android Views** (Exact): `setCollectionInfo()` + `setCollectionItemInfo()` (state)
- **Jetpack Compose** (Exact): `semantics { collectionInfo; collectionItemInfo }` (state)
- **React Native** (None): none (none)
- **Flutter** (Weak): none explicit; the Android bridge sets collection info on scrollables itself (workaround)

## `aria-required`

**Fidelity: None**

- **UIKit** (None): none; add to the label (workaround)
- **SwiftUI** (None): none (workaround)
- **Android Views** (None): none known (workaround)
- **Jetpack Compose** (None): none (workaround)
- **React Native** (None): none (workaround)
- **Flutter** (None): `Semantics(isRequired:)` exists but neither mobile bridge reads it (workaround)

## `aria-roledescription`

**Fidelity: None**

- **UIKit** (None): none (none)
- **SwiftUI** (None): none (none)
- **Android Views** (Exact): `setRoleDescription()`, a compat extra that TalkBack reads; there is no framework API (state)
- **Jetpack Compose** (None): none; there is no role-description semantics property and `Role` is a closed set (none)
- **React Native** (None): none; `role` and `accessibilityRole` are both closed sets (none)
- **Flutter** (None): none (none)

## `aria-controls` / `aria-owns` / `aria-flowto`

**Fidelity: None** - Reading-order APIs are the nearest thing, and they are not relationships.

- **Appt:** [accessibility-order](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-order)
- **UIKit** (Weak): none; `accessibilityElements` sets reading order (workaround)
- **SwiftUI** (Weak): `.accessibilitySortPriority()` (workaround)
- **Android Views** (Weak): `accessibilityTraversalAfter` / `Before` (workaround)
- **Jetpack Compose** (Weak): `semantics { isTraversalGroup = true; traversalIndex }` (workaround)
- **React Native** (None): none (none)
- **Flutter** (Weak): `controlsNodes` exists but neither mobile bridge reads it; `sortKey: OrdinalSortKey()` for reading order (workaround)
