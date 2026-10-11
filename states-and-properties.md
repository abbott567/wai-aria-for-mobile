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

**Fidelity: None** - No iOS trait exists, but the value string sounds the same as the web. On Android 17 with TalkBack 17 the expand and collapse actions alone are announced as a collapsed or expanded state on focus, but a change is not announced at all, only a beep. Adding `stateDescription` announces the change immediately, at the cost of the state being spoken twice on focus ("Collapsed, collapsed"). Neither form gives both, which is why Android stays Partial. Older TalkBack versions unverified.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **Web, heard:** Safari on macOS with VoiceOver, 1 Oct 2026: "Show details, collapsed, button"; after activation "Show details, expanded, button"; then "Delivery takes 3 to 5 days"
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Show details collapsed button"; after activation "Show details expanded button" at once
- **UIKit** (Partial): `accessibilityValue = "Expanded"` / `"Collapsed"` (value)
- **SwiftUI** (Partial): `.accessibilityValue("Expanded")` (value)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Show details, collapsed, button" with `accessibilityValue`; after activation "Show details, expanded"; then "Delivery takes 3 to 5 days"
- **Android Views** (Partial): `ACTION_EXPAND` / `ACTION_COLLAPSE` handled in `performAccessibilityAction`, which TalkBack 17 speaks as a state on focus but not on change; add `setStateDescription` (API 30, a compat extra before) to have the change announced, accepting a doubled state on focus (action + value)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Collapsed, collapsed, show details views, button, double tap to activate, actions available..." for a button with `ACTION_EXPAND` added and `setStateDescription("Collapsed")`. Double tap did nothing and the expand action said "action not supported" because the probe had not implemented either; fixed afterwards
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026, after the fix: "Collapsed, show details views actions only, button, double tap to activate, actions available, use tap with three fingers to view"; on activation only a muted beep until focus left and returned, then "Expanded, show details views actions only, button..."
- **Jetpack Compose** (Partial): `semantics { expand {} collapse {} }`, which TalkBack 17 speaks as a state on focus but not on change; add `stateDescription` to have the change announced, accepting a doubled state on focus (action + value)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Collapsed, collapsed, show details, button, double tap to activate, actions available, swipe up or swipe down and double tap to activate" with both the expand action and `stateDescription = "Collapsed"`; after activation "Expanded, expanded, show details, button..."; then "Delivery takes 3 to 5 days". The state was spoken once by TalkBack from the action and once from the description
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026, second pass: actions only, "Collapsed, show details, actions only, button, double tap to activate, actions available, use tap with three fingers to view"; on activation only a muted beep, no announcement, until focus left and returned, then "Expanded, show details, actions only, button...". Actions plus stateDescription, "Collapsed, collapsed, show details, actions plus state description, button..."; on activation "Expanded" at once; on return "Expanded, expanded, ..."
- **React Native** (Partial): `aria-expanded` / `accessibilityState={{ expanded }}`; on iOS RN appends "expanded" / "collapsed" to the value string (state / value)
- **Flutter** (None): `Semantics(expanded:)` + `onExpand` / `onCollapse`; Android gets the expand / collapse actions, and `setExpandedState()` on API 36+; the iOS bridge ignores it (action / none)

## `aria-checked`

**Fidelity: Weak** - `mixed` maps to `ToggleableState.Indeterminate` on Compose and to `checked: "mixed"` in RN. On iOS 17+ the toggle trait is announced as "switch button", so a checkbox never sounds like a checkbox, and a value of "mixed" is spoken as given; before iOS 17 there is no mixed state. RN speaks "mixed" as value text on iOS. On Android 17 with TalkBack 17 a checkable node whose class is not a real `CheckBox`, whether Compose `toggleable` or a Views node made checkable through a delegate, is announced as "Ticked" when checked and with no state at all when unchecked, and a toggle produces only a beep. Compare the native `CheckBox` in the checkbox role entry before trusting that.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **Web, heard:** Safari on macOS with VoiceOver, 1 Oct 2026: "ticked, tickbox, agree to terms, ticked, tickbox"; "white rectangle, select all, mixed, tickbox" where the rectangle was an unhidden glyph in the probe; neither responded to Space or Enter because the probe lacked a key handler, fixed afterwards, after which Space gave "unticked"
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Agree to terms ticked tickbox"; after activation "unticked Agree to terms tickbox" at once; on return "Agree to terms unticked tickbox"
- **UIKit** (Partial): `.toggleButton` trait + `accessibilityValue` (iOS 17+); before that, value text `"checked"` (state / value)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 1 Oct 2026: "Agree to terms, switch button, checked, double tap to toggle setting" for the `.toggleButton` trait + value; activation said "Checked" and the value never changed because the probe had no handler, fixed afterwards, after which activation said "Unchecked"
- **SwiftUI** (Partial): `.accessibilityAddTraits(.isToggle)` + value (iOS 17+); `Toggle` does it natively (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 1 Oct 2026: "Agree to terms, switch button, checked, double tap to toggle setting" for `.isToggle` + value; on toggle "Unchecked"; on return "Agree to terms, switch button, unchecked, double tap to toggle setting". Mixed: "Select all, switch button, mixed, double tap to toggle setting" and "Mixed" on activation, the value being the probe's own string
- **Android Views** (Exact): `isCheckable` + `isChecked` on the node (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Ticked, agree to terms, views, custom checkable, double tap to toggle" for a `TextView` whose node was made checkable and checked through a delegate; a double tap gave only a beep because the probe's click event carried no checked flag, fixed afterwards
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026, after the fix: "Agree to terms views custom checkable, double tap to toggle" with no state, and only a beep on double tap. A node dump showed the node checkable and unchecked at that moment, so the taps had worked; TalkBack 17 simply says nothing for an unchecked custom checkable node, on focus or on change, while saying "Ticked" when it is checked
- **Jetpack Compose** (Partial): `Modifier.toggleable()` or `semantics { toggleableState }`; on TalkBack 17 the unchecked state is silent and a toggle gives only a beep, unlike a native `CheckBox` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Ticked, agree to terms, tickbox, double tap to toggle" for `toggleable(role = Checkbox)`; on toggle only a muted beep; on return "Agree to terms, tickbox, double tap to toggle" with no unticked state spoken. Mixed: "Partially ticked, select all mixed, tickbox, double tap to toggle" for `triStateToggleable(Indeterminate)`, unchanged on activation by design
- **React Native** (Partial): `aria-checked` / `accessibilityState={{ checked }}` (state)
- **Flutter** (Weak): `Semantics(checked:, mixed:)`; Android `CheckBox` class + `setChecked()`, mixed on API 36+; iOS gets the button trait plus a value of "1" / "0", which VoiceOver reads out literally as "Agree to terms, 1, button" (device test 25 Sep 2026 on a UIKit re-creation of that tree), and nothing for a radio (state / value)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Agree to terms, 1, button", then "Agree to terms, 0" on activation, for a UIKit re-creation of the tree Flutter's bridge builds

## `aria-selected`

**Fidelity: Exact**

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **Web, heard:** Safari on macOS with VoiceOver, 1 Oct 2026: "Inbox, selected, tab, 1 of 2" and "Sent, tab, 2 of 2"; selection is static in the probe
- **UIKit** (Exact): `.selected` trait (state)
- **SwiftUI** (Exact): `.accessibilityAddTraits(.isSelected)` (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 1 Oct 2026: "Selected, inbox, button" and "Sent, button" for `.isSelected` on the first of two buttons; static in the probe
- **Android Views** (Exact): `isSelected` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Selected, inbox views, button, out of list, double tap to activate" for a `Button` with `isSelected = true`; "out of list" marked leaving the Compose group above it; static in the probe
- **Jetpack Compose** (Exact): `Modifier.selectable()` or `semantics { selected }` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Selected, inbox, tab 1 of 2" and "Sent, tab 2 of 2, double tap to activate" for `selectable(role = Tab)` inside `selectableGroup()`; static in the probe
- **React Native** (Exact): `aria-selected` / `accessibilityState={{ selected }}` (state)
- **Flutter** (Exact): `Semantics(selected:)`; iOS `.selected` trait, Android `setSelected()` (state)

## `aria-pressed`

**Fidelity: Partial** - No native platform separates pressed from checked; both land on the toggle machinery.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Bold selected toggle button"
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Bold selected toggle button"; after activation "Bold toggle button"
- **UIKit** (Partial): `.toggleButton` trait + value `"On"` / `"Off"` (iOS 17+); before that, `.selected` (state)
- **SwiftUI** (Partial): `.isToggle` trait + value (iOS 17+) (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Bold, Switch button, On, Double-tap to toggle setting." for `.isToggle` + value
- **Android Views** (Partial): `isChecked` on a checkable node, or `stateDescription` (state / value)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Bold on, switch" for a `ToggleButton` widget
- **Jetpack Compose** (Partial): `Modifier.toggleable(role = Role.Checkbox)`, which is what Material 3's `IconToggleButton` uses (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "ticked, capital B, tick box" for Material 3's `FilledIconToggleButton`; a click said nothing, and on return the state was gone: "capital B, tick box"
- **React Native** (Partial): `accessibilityRole="togglebutton"` + `accessibilityState={{ checked }}` (state)
- **Flutter** (Partial): `Semantics(toggled:)`; Android `Switch` class; iOS a hidden native `UISwitch` proxy (state)

## `aria-disabled`

**Fidelity: Exact** - Web `aria-disabled` keeps the element focusable; native disabled controls also stay in the reading order (VoiceOver reads "dimmed").

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Submit dimmed button"
- **UIKit** (Exact): `.notEnabled` trait; `isEnabled = false` on controls (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Submit, Button" for a `UIButton` with `isEnabled = false` inside a SwiftUI wrapper, with no "dimmed"; whether the wrapper dropped the trait is untested
- **SwiftUI** (Exact): `.disabled(true)`, which also blocks input; SwiftUI's trait set has no not-enabled trait (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Submit, dimmed, Button" for `.disabled(true)`
- **Android Views** (Exact): `isEnabled = false` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Submit (Views), button, disabled"
- **Jetpack Compose** (Exact): `semantics { disabled() }` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Submit, button, disabled" for `enabled = false`; "Submit (semantics disabled), disabled" for a text with `semantics { disabled() }`
- **React Native** (Exact): `aria-disabled` / `accessibilityState={{ disabled }}` (state)
- **Flutter** (Exact): `Semantics(enabled: false)`; iOS `.notEnabled`, Android `setEnabled(false)` (state)

## `aria-current`

**Fidelity: Partial** - Loses the token (`page`, `step`, `date`, `location`); nothing native distinguishes them.

- **Appt:** [accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "current page link Home", then "link Orders", "link Account", inside "Site navigation"
- **UIKit** (Partial): `.selected` trait for the current tab or page; otherwise value text (state / value)
- **SwiftUI** (Partial): `.isSelected` trait or value (state / value)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "selected, Home, Link", then "Orders, Link", "Account, Link"
- **Android Views** (Partial): `isSelected` (state)
- **Jetpack Compose** (Partial): `semantics { selected }` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Selected, Home, button", "Not selected, Orders, button" for `semantics { role = Role.Button; selected }`; a selected button is told apart from the others, but nothing says page
- **React Native** (Partial): `accessibilityState={{ selected }}` (state)
- **Flutter** (Partial): `Semantics(selected:)` (state)

## `aria-busy`

**Fidelity: Weak**

- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Loading results website region busy"
- **UIKit** (Weak): none; `.updatesFrequently` trait or an announcement (workaround)
- **SwiftUI** (Weak): none; `.updatesFrequently` trait or an announcement (workaround)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Loading results"; the `.updatesFrequently` trait added nothing audible
- **Android Views** (Weak): none (workaround)
- **Jetpack Compose** (Weak): none (workaround)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Loading results", nothing more
- **React Native** (Partial): `aria-busy` / `accessibilityState={{ busy }}`; on iOS RN appends "busy" to the value string (state / value)
- **Flutter** (Weak): none; `SemanticsRole.loadingSpinner` exists but neither mobile bridge reads it (workaround)

## `aria-invalid` + `aria-errormessage`

**Fidelity: Weak** - Android is the only platform with a first-class invalid state. In Compose the `error` semantics import is easy to confuse with Kotlin's `error()`, which throws.

- **Appt:** [input-errors](https://github.com/appt-org/accessibility-code-examples/tree/main/input-errors)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "craig@ Insertion at beginning of text. Email invalid data email field", then "Enter an email address in the correct format" as the next item
- **UIKit** (Weak): none; put the error in the label, value or hint (workaround)
- **SwiftUI** (Weak): none; show a `Text` and post an announcement of the error (workaround)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "craig at, invalid, enter an email address in the correct format, Text field, Double-tap to edit." with the error written into `accessibilityValue`
- **Android Views** (Exact): `setError()` (API 21) + `setContentInvalid(true)` (API 19) on the node; `TextInputLayout.error` (state)
- **Jetpack Compose** (Exact): `semantics { error("...") }` + `TextField(isError = true)` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Error: Enter an email address in the correct format, craig@, edit box, Email" for `TextField(isError = true)` with `semantics { error() }`; the error is spoken first
- **React Native** (Weak): none; no error-message prop exists in the current docs or types (workaround)
- **Flutter** (Weak): `validationResult: SemanticsValidationResult.invalid` exists but neither mobile bridge reads it; put the error in the label or announce it (workaround)

## `aria-live` (+ `aria-atomic`, `aria-relevant`)

**Fidelity: Weak** - Android has real live regions. iOS is imperative: you announce the change yourself, so `atomic` and `relevant` mean nothing there. A Compose live region does not fire on a `text` change alone; Appt's workaround sets `contentDescription` to the same string.

- **Appt:** [accessibility-live-region](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-live-region)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Add item button", then "0 items in basket" on the region itself
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after activating Add item, "1 items in basket" at once
- **UIKit** (Weak): none; `UIAccessibility.post(notification: .announcement)`; `accessibilitySpeechQueueAnnouncement` for polite (workaround)
- **SwiftUI** (Weak): `.updatesFrequently` trait for a focused element; otherwise `AccessibilityNotification.Announcement("...").post()` with `accessibilitySpeechAnnouncementPriority` `.high` / `.low` as the nearest thing to assertive / polite (iOS 17+); `accessibilitySpeechQueueAnnouncement` before that (workaround)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Add item was followed by "1 items in basket" from `AccessibilityNotification.Announcement` at low priority
- **Android Views** (Exact): `setAccessibilityLiveRegion(POLITE / ASSERTIVE)` (state)
- **Jetpack Compose** (Exact): `semantics { liveRegion = LiveRegionMode.Polite }` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: focusing the region read "0 items in basket"; clicking Add item was followed at once by "1 items in basket" with no focus change, for `liveRegion = Polite` plus the `contentDescription` workaround
- **React Native** (Weak): `aria-live` / `accessibilityLiveRegion`, Android only (state / none)
- **Flutter** (Weak): `Semantics(liveRegion: true)`; Android live region, polite only; iOS `.updatesFrequently` plus an announcement when the label changes; `SemanticsService.sendAnnouncement()` for one-off messages (`announce()` is deprecated since 3.35, and Google deprecates announcement events on Android) (state / workaround)

## `aria-modal`

**Fidelity: Weak** - Focus after the modal closes is the other half of this. iOS can place it: `@AccessibilityFocusState` in SwiftUI, a `.screenChanged` notification in UIKit. Compose has no reliable programmatic accessibility-focus placement (`FocusRequester` moves input focus only), so on Android point developers at `Dialog` / `AlertDialog` rather than naming a focus destination.

- **Appt:** [accessibility-modal](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-modal)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Delete item button"
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after activating Delete item, "Delete this item? web dialogue with 4 items Cancel button"
- **UIKit** (Exact): `accessibilityViewIsModal = true` (state)
- **SwiftUI** (Exact): `.accessibilityAddTraits(.isModal)`; presented sheets and alerts are modal already (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Delete item was followed by "Delete this item?, Heading", focus landing on the sheet's heading
- **Android Views** (Weak): none; hide the background with `noHideDescendants` or use a `Dialog` window (workaround)
- **Jetpack Compose** (Weak): `Dialog` / `AlertDialog` trap focus; `paneTitle` on a custom pane names it but does not trap (workaround)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: clicking Delete item was followed by "Delete this item?", the `AlertDialog` title, with focus moved into the dialog
- **React Native** (Weak): `accessibilityViewIsModal`, iOS only (state / none)
- **Flutter** (Weak): `BlockSemantics` / `ModalBarrier` hide what is behind, as `showDialog` does; `scopesRoute` + `namesRoute` name the route (workaround)

## `aria-valuenow` / `valuemin` / `valuemax` / `valuetext`

**Fidelity: Partial** - iOS carries only the current value as text; min and max are not announced. `valuetext` becomes the iOS value string or Android `stateDescription`.

- **Appt:** [accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "40 percent Volume slider"
- **UIKit** (Partial): `.adjustable` trait + `accessibilityValue` + `accessibilityIncrement()` / `Decrement()` (value + action)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Volume, 40 percent, adjustable, Swipe up or down with one finger to adjust the value." for the `.adjustable` trait with increment and decrement
- **SwiftUI** (Partial): `.accessibilityValue()` + `.accessibilityAdjustableAction {}` (value + action)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Volume 40 percent, adjustable, Swipe up or down with one finger to adjust the value."
- **Android Views** (Exact): `setRangeInfo(RangeInfoCompat)` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "40.0 per cent, Volume, progress bar" for a `TextView` given only `setRangeInfo()`; range info alone makes TalkBack call it a progress bar
- **Jetpack Compose** (Exact): `Modifier.progressSemantics(value, range)` or `semantics { progressBarRangeInfo }`; `setProgress` action (state + action)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "40 percent, Volume, slider" with the hint "Swipe up or swipe down to adjust" for `progressSemantics` + `setProgress`
- **React Native** (Partial): `aria-valuenow` etc. / `accessibilityValue={{ min, max, now, text }}` (state)
- **Flutter** (Partial): `Semantics(value:, increasedValue:, decreasedValue:)` + `onIncrease` / `onDecrease`; iOS `.adjustable` + value string, Android `SeekBar` class, no range info (value + action)

## `aria-haspopup`

**Fidelity: Weak** - Put the outcome in the hint ("opens a menu"). iOS announces "Pop Up Button" only for system `Menu` / `UIMenu`, through a private trait. Use `accessibilityValue` for expanded / collapsed only when the trigger stays reachable after the popup opens.

- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Options menu pop-up button"
- **UIKit** (Weak): none; say it in `accessibilityHint` (workaround)
- **SwiftUI** (Weak): none; hint (workaround)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Options (system Menu), Button, Pop-up button, Double-tap to activate the picker" for a `Menu`; "Options (custom, hint), Button, Opens a menu" for a button with a hint
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the system `Menu` moved the cursor to "Rename, Button"
- **Android Views** (Weak): `setCanOpenPopup(true)` (API 19) exists but TalkBack 15 announces nothing for it (device test 25 Sep 2026), so hint (state / workaround)
  - Heard: Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Filters, button" then "Double-tap to activate" for a button with `setCanOpenPopup(true)`, identical to a plain button
- **Jetpack Compose** (Weak): none (workaround)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Options, button" for the trigger of a `DropdownMenu`
- **React Native** (Weak): none (workaround)
- **Flutter** (Weak): none; `SemanticsRole.comboBox` and `.menu` become a `Spinner` on Android, nothing on iOS (workaround)

## `aria-level` (with `role="heading"`)

**Fidelity: Partial** - Only SwiftUI carries a level, for the rotor; VoiceOver speaks no level anywhere, and on iOS 26 `.accessibilityHeading()` alone was not even announced as a heading. Android has no heading levels at all. Appt's Compose sample uses `clearAndSetSemantics { heading() }`, which drops the text; use `semantics` instead.

- **Appt:** [screen-headers](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-headers)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "heading level 2 Delivery"
- **UIKit** (Partial): `.header` trait, no level (state)
- **SwiftUI** (Partial): `.accessibilityHeading(.h1)` sets a level for the rotor but on iOS 26 did not make VoiceOver say heading; add the `.isHeader` trait as well, and no level is spoken (state)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery" with no heading word at all for `.accessibilityHeading(.h2)` on its own; "Returns, Heading." for `.isHeader`
- **Android Views** (Partial): `setAccessibilityHeading(true)` (API 28, a compat extra before), no level (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Returns (Views heading), heading"
- **Jetpack Compose** (Partial): `semantics { heading() }`, no level (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Delivery, heading"
- **React Native** (Partial): `accessibilityRole="header"`, no level (state)
- **Flutter** (Partial): `Semantics(headingLevel:)`; iOS `.header` trait, Android `setHeading()` (API 28+); the level itself reaches only the web (state)

## `aria-posinset` / `aria-setsize`

**Fidelity: None** - TalkBack can announce "item 3 of 10"; VoiceOver does not announce position in custom lists.

- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "list 3 items", "Apples 1 of 3", "Pears 2 of 3", "Plums", "end of list"
- **UIKit** (None): none (none)
- **SwiftUI** (None): none (none)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Apples", "Pears", "Plums", no position
- **Android Views** (Exact): `setCollectionInfo()` + `setCollectionItemInfo()` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Apples (Views), 1 of 3, in list, 3 items" for `setCollectionInfo()` + `setCollectionItemInfo()`
- **Jetpack Compose** (Exact): `semantics { collectionInfo; collectionItemInfo }` (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Apples, 1 of 3, in list, 3 items", "Pears, 2 of 3", "Plums, 3 of 3" for `collectionInfo` + `collectionItemInfo`
- **React Native** (None): none (none)
- **Flutter** (Weak): none explicit; the Android bridge sets collection info on scrollables itself (workaround)

## `aria-required`

**Fidelity: None**

- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Name required edit text"
- **UIKit** (None): none; add to the label (workaround)
- **SwiftUI** (None): none (workaround)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Name (required), Text field, Double-tap to edit."
- **Android Views** (None): none known (workaround)
- **Jetpack Compose** (None): none (workaround)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Edit box, Name (required)"; the word comes only from the label
- **React Native** (None): none (workaround)
- **Flutter** (None): `Semantics(isRequired:)` exists but neither mobile bridge reads it (workaround)

## `aria-roledescription`

**Fidelity: None**

- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Welcome slide" on entering the region, then "Welcome to the tour", "end of Welcome slide"
- **UIKit** (None): none (none)
- **SwiftUI** (None): none (none)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Welcome, slide", the word coming from the label
- **Android Views** (Exact): `setRoleDescription()`, a compat extra that TalkBack reads; there is no framework API (state)
  - Heard: Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Welcome to the tour (Views), Slide" for `setRoleDescription("Slide")`
- **Jetpack Compose** (None): none; there is no role-description semantics property and `Role` is a closed set (none)
- **React Native** (None): none; `role` and `accessibilityRole` are both closed sets (none)
- **Flutter** (None): none (none)

## `aria-controls` / `aria-owns` / `aria-flowto`

**Fidelity: None** - Reading-order APIs are the nearest thing, and they are not relationships.

- **Appt:** [accessibility-order](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-order)
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Toggle filters button"; the controlled panel was hidden
- **Web, heard:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after activating Toggle filters, nothing was spoken; the controlled panel appeared silently
- **UIKit** (Weak): none; `accessibilityElements` sets reading order (workaround)
- **SwiftUI** (Weak): `.accessibilitySortPriority()` (workaround)
  - Heard: iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Toggle filters, Button"; the panel was hidden so sort priority had nothing to reorder
- **Android Views** (Weak): `accessibilityTraversalAfter` / `Before` (workaround)
- **Jetpack Compose** (Weak): `semantics { isTraversalGroup = true; traversalIndex }` (workaround)
- **React Native** (None): none (none)
- **Flutter** (Weak): `controlsNodes` exists but neither mobile bridge reads it; `sortKey: OrdinalSortKey()` for reading order (workaround)
