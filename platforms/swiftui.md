# SwiftUI

Every entry's SwiftUI line, generated from `data/`. See `README.md` for the tags and the fidelity scale.

## States and properties

| ARIA | Fidelity | SwiftUI |
| --- | --- | --- |
| `aria-label` | Exact | `.accessibilityLabel()` (state) |
| `aria-labelledby` | Exact | `.accessibilityLabeledPair()` (iOS 14+), which names the content from the label; `LabeledContent` for an input and its label (ref) |
| `aria-describedby` | Partial | `.accessibilityHint()` or `.accessibilityCustomContent(_:_:importance:)` (value) |
| `aria-hidden` | Exact | `.accessibilityHidden(true)` (state) |
| `aria-expanded` | Partial | `.accessibilityValue("Expanded")` (value) |
| `aria-checked` | Partial | `.accessibilityAddTraits(.isToggle)` + value (iOS 17+); `Toggle` does it natively (state) |
| `aria-selected` | Exact | `.accessibilityAddTraits(.isSelected)` (state) |
| `aria-pressed` | Partial | `.isToggle` trait + value (iOS 17+) (state) |
| `aria-disabled` | Exact | `.disabled(true)`, which also blocks input; SwiftUI's trait set has no not-enabled trait (state) |
| `aria-current` | Partial | `.isSelected` trait or value (state / value) |
| `aria-busy` | Weak | none; `.updatesFrequently` trait or an announcement (workaround) |
| `aria-invalid` + `aria-errormessage` | Weak | none; show a `Text` and post an announcement of the error (workaround) |
| `aria-live` (+ `aria-atomic`, `aria-relevant`) | Weak | `.updatesFrequently` trait for a focused element; otherwise `AccessibilityNotification.Announcement("...").post()` with `accessibilitySpeechAnnouncementPriority` `.high` / `.low` as the nearest thing to assertive / polite (iOS 17+); `accessibilitySpeechQueueAnnouncement` before that (workaround) |
| `aria-modal` | Exact | `.accessibilityAddTraits(.isModal)`; presented sheets and alerts are modal already (state) |
| `aria-valuenow` / `valuemin` / `valuemax` / `valuetext` | Partial | `.accessibilityValue()` + `.accessibilityAdjustableAction {}` (value + action) |
| `aria-haspopup` | Weak | none; hint (workaround) |
| `aria-level` (with `role="heading"`) | Partial | `.accessibilityHeading(.h1)` sets a level for the rotor but on iOS 26 did not make VoiceOver say heading; add the `.isHeader` trait as well, and no level is spoken (state) |
| `aria-posinset` / `aria-setsize` | None | none (none) |
| `aria-required` | None | none (workaround) |
| `aria-roledescription` | None | none (none) |
| `aria-controls` / `aria-owns` / `aria-flowto` | Weak | `.accessibilitySortPriority()` (workaround) |

## Roles

| ARIA | Fidelity | SwiftUI |
| --- | --- | --- |
| `button` | Exact | `Button`; `.accessibilityAddTraits(.isButton)` on anything else (state) |
| `link` | Exact | `Link`; `.accessibilityAddTraits(.isLink)`; the `link` attribute on an `AttributedString` for inline links (state) |
| `checkbox` | Partial | `Toggle` with `.checkboxStyle` on macOS only; `.isToggle` trait + value on iOS (state / value) |
| `radio` / `radiogroup` | Weak | `Picker` with `.pickerStyle(.radioGroup)` on macOS only; `.isSelected` trait on iOS (workaround) |
| `switch` | Exact | `Toggle` (state) |
| `textbox` / `searchbox` | Exact | `TextField`; `.searchable()` for search; `.isSearchField` trait (state) |
| `combobox` / `listbox` / `option` | Partial | `Picker` with `.menu` style announces "pop-up button" (state) |
| `slider` | Exact | `Slider`; `.accessibilityAdjustableAction {}` on anything else (state + action) |
| `spinbutton` | Partial | `Stepper`, which VoiceOver exposes as separate increment and decrement buttons; `.accessibilityAdjustableAction {}` for a real adjustable (state + action) |
| `progressbar` | Partial | `ProgressView`, spoken as label and value with no role word (state) |
| `heading` | Exact | `.accessibilityHeading(.h1)` or `.accessibilityAddTraits(.isHeader)` (state) |
| `img` | Exact | `Image`; `.accessibilityAddTraits(.isImage)` (state) |
| `list` / `listitem` | Weak | `List` (workaround) |
| `table` / `grid` / `row` / `cell` | Weak | `Table` on macOS only; `Grid` has no semantics (workaround) |
| `tablist` / `tab` / `tabpanel` | Partial | `TabView`; `.isTabBar` trait on a `.contain` container (iOS 17+), which gives "Tab, 1 of 2" on the children (state) |
| `menu` / `menuitem` | Weak | `Menu`; no trait for custom (state / none) |
| `dialog` / `alertdialog` | Partial | `.alert()` / `.confirmationDialog()` / `.sheet()`; `.isModal` trait on a custom view (state) |
| `alert` / `status` | Weak | `AccessibilityNotification.Announcement("...").post()` (iOS 17+), with `accessibilitySpeechAnnouncementPriority` `.high` for alert and `.low` for status (workaround) |
| `tooltip` | Weak | `.help()`, macOS only; use `.accessibilityHint()` (workaround) |
| `group` / `region` | Partial | `.accessibilityElement(children: .contain)` keeps children as separate elements, `.combine` merges them into one, and hides a `TextField` from VoiceOver entirely; add `.accessibilityLabel()` either way (state) |
| `banner` / `navigation` / `main` / `contentinfo` | None | none (none) |
| `separator` | None | `Divider` is hidden from VoiceOver (none) |
| `presentation` / `none` | Exact | `.accessibilityHidden(true)` or `.accessibilityElement(children: .ignore)` (state) |
