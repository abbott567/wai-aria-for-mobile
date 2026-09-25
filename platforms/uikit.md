# UIKit

Every entry's UIKit line, generated from `data/`. See `README.md` for the tags and the fidelity scale.

## States and properties

| ARIA | Fidelity | UIKit |
| --- | --- | --- |
| `aria-label` | Exact | `accessibilityLabel` (state) |
| `aria-labelledby` | Weak | none; concatenate into `accessibilityLabel` (workaround) |
| `aria-describedby` | Partial | `accessibilityHint` (value); `AXCustomContent` through `accessibilityCustomContent` is the closer match (value) |
| `aria-hidden` | Exact | `isAccessibilityElement = false` for one element, `accessibilityElementsHidden = true` for a subtree (state) |
| `aria-expanded` | Partial | `accessibilityValue = "Expanded"` / `"Collapsed"` (value) |
| `aria-checked` | Partial | `.toggleButton` trait + `accessibilityValue` (iOS 17+); before that, value text `"checked"` (state / value) |
| `aria-selected` | Exact | `.selected` trait (state) |
| `aria-pressed` | Partial | `.toggleButton` trait + value `"On"` / `"Off"` (iOS 17+); before that, `.selected` (state) |
| `aria-disabled` | Exact | `.notEnabled` trait; `isEnabled = false` on controls (state) |
| `aria-current` | Partial | `.selected` trait for the current tab or page; otherwise value text (state / value) |
| `aria-busy` | Weak | none; `.updatesFrequently` trait or an announcement (workaround) |
| `aria-invalid` + `aria-errormessage` | Weak | none; put the error in the label, value or hint (workaround) |
| `aria-live` (+ `aria-atomic`, `aria-relevant`) | Weak | none; `UIAccessibility.post(notification: .announcement)`; `accessibilitySpeechQueueAnnouncement` for polite (workaround) |
| `aria-modal` | Exact | `accessibilityViewIsModal = true` (state) |
| `aria-valuenow` / `valuemin` / `valuemax` / `valuetext` | Partial | `.adjustable` trait + `accessibilityValue` + `accessibilityIncrement()` / `Decrement()` (value + action) |
| `aria-haspopup` | Weak | none; say it in `accessibilityHint` (workaround) |
| `aria-level` (with `role="heading"`) | Partial | `.header` trait, no level (state) |
| `aria-posinset` / `aria-setsize` | None | none (none) |
| `aria-required` | None | none; add to the label (workaround) |
| `aria-roledescription` | None | none (none) |
| `aria-controls` / `aria-owns` / `aria-flowto` | Weak | none; `accessibilityElements` sets reading order (workaround) |

## Roles

| ARIA | Fidelity | UIKit |
| --- | --- | --- |
| `button` | Exact | `.button` trait; `UIButton` sets it (state) |
| `link` | Exact | `.link` trait; `UITextView` with `dataDetectorTypes` exposes inline links (state) |
| `checkbox` | Partial | none as a trait; `.toggleButton` + value (iOS 17+), or `.button` + value `"checked"` (state / value) |
| `radio` / `radiogroup` | Weak | none; `.button` + `.selected` trait, group via `accessibilityContainerType` or a label prefix (workaround) |
| `switch` | Partial | `UISwitch` announces "switch button" through a private trait, whose raw value RN hard-codes; custom views have only `.toggleButton` (iOS 17+) (state) |
| `textbox` / `searchbox` | Exact | `UITextField` / `UITextView` announce "text field"; `.searchField` trait for search (state) |
| `combobox` / `listbox` / `option` | Weak | none; `UIPickerView` or a presented list of `.button` rows; say "pop-up button" in a hint (workaround) |
| `slider` | Exact | `.adjustable` trait + `accessibilityValue` + `accessibilityIncrement()` / `Decrement()`; `UISlider` sets it (state + action) |
| `spinbutton` | Partial | `.adjustable` trait; `UIStepper` (state + action) |
| `progressbar` | Partial | `UIProgressView` announces "progress indicator"; `.updatesFrequently` trait + value for custom (state / value) |
| `heading` | Exact | `.header` trait (state) |
| `img` | Exact | `.image` trait; `UIImageView` sets it (state) |
| `list` / `listitem` | Weak | none; `UITableView` and `UICollectionView` give container semantics, VoiceOver never says "list" (workaround) |
| `table` / `grid` / `row` / `cell` | Weak | none; `UICollectionView` container (workaround) |
| `tablist` / `tab` / `tabpanel` | Partial | `.tabBar` trait on any element that represents an ordered list of tabs (iOS 10+); `UITabBar` items announce "tab, 1 of 3" + `.selected` (state) |
| `menu` / `menuitem` | Weak | `UIMenu` announces "pop-up button" then a list; custom `.button` rows in a `accessibilityContainerType` group (workaround) |
| `dialog` / `alertdialog` | Partial | `UIAlertController` announces "alert"; custom views use `accessibilityViewIsModal` + `.screenChanged` notification (state) |
| `alert` / `status` | Weak | none; `UIAccessibility.post(notification: .announcement)` (workaround) |
| `tooltip` | Weak | none; `UIToolTipInteraction` (iOS 15+, iPadOS pointer only); use `accessibilityHint` (workaround) |
| `group` / `region` | Partial | `accessibilityContainerType = .semanticGroup` + `accessibilityLabel` on the container; or `shouldGroupAccessibilityChildren` (state) |
| `banner` / `navigation` / `main` / `contentinfo` | None | none; `UINavigationBar` and `UIToolbar` are announced by name, no landmark navigation (none) |
| `separator` | None | none; VoiceOver skips `UIView` dividers with no label (none) |
| `presentation` / `none` | Exact | `isAccessibilityElement = false` (state) |
