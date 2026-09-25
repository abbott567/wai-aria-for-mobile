# Flutter

Every entry's Flutter line, generated from `data/`. See `README.md` for the tags and the fidelity scale.

## States and properties

| ARIA | Fidelity | Flutter |
| --- | --- | --- |
| `aria-label` | Exact | `Semantics(label:)`; iOS `accessibilityLabel`, Android `contentDescription` (state) |
| `aria-labelledby` | None | none; no element reference exists, `traversalParentIdentifier` is reading order (none) |
| `aria-describedby` | Partial | `Semantics(hint:)`; iOS `accessibilityHint`, Android joins value, label and hint with commas into the content description, in that order; `tooltip:` is appended to the iOS label and becomes `setTooltipText()` on Android (value) |
| `aria-hidden` | Exact | `ExcludeSemantics` widget or `Semantics(excludeSemantics: true)`; `hidden` flag (state) |
| `aria-expanded` | None | `Semantics(expanded:)` + `onExpand` / `onCollapse`; Android gets the expand / collapse actions, and `setExpandedState()` on API 36+; the iOS bridge ignores it (action / none) |
| `aria-checked` | Weak | `Semantics(checked:, mixed:)`; Android `CheckBox` class + `setChecked()`, mixed on API 36+; iOS gets the button trait plus a value of "1" / "0", which VoiceOver reads out literally as "Agree to terms, 1, button" (device test 25 Sep 2026 on a UIKit re-creation of that tree), and nothing for a radio (state / value) |
| `aria-selected` | Exact | `Semantics(selected:)`; iOS `.selected` trait, Android `setSelected()` (state) |
| `aria-pressed` | Partial | `Semantics(toggled:)`; Android `Switch` class; iOS a hidden native `UISwitch` proxy (state) |
| `aria-disabled` | Exact | `Semantics(enabled: false)`; iOS `.notEnabled`, Android `setEnabled(false)` (state) |
| `aria-current` | Partial | `Semantics(selected:)` (state) |
| `aria-busy` | Weak | none; `SemanticsRole.loadingSpinner` exists but neither mobile bridge reads it (workaround) |
| `aria-invalid` + `aria-errormessage` | Weak | `validationResult: SemanticsValidationResult.invalid` exists but neither mobile bridge reads it; put the error in the label or announce it (workaround) |
| `aria-live` (+ `aria-atomic`, `aria-relevant`) | Weak | `Semantics(liveRegion: true)`; Android live region, polite only; iOS `.updatesFrequently` plus an announcement when the label changes; `SemanticsService.sendAnnouncement()` for one-off messages (`announce()` is deprecated since 3.35, and Google deprecates announcement events on Android) (state / workaround) |
| `aria-modal` | Weak | `BlockSemantics` / `ModalBarrier` hide what is behind, as `showDialog` does; `scopesRoute` + `namesRoute` name the route (workaround) |
| `aria-valuenow` / `valuemin` / `valuemax` / `valuetext` | Partial | `Semantics(value:, increasedValue:, decreasedValue:)` + `onIncrease` / `onDecrease`; iOS `.adjustable` + value string, Android `SeekBar` class, no range info (value + action) |
| `aria-haspopup` | Weak | none; `SemanticsRole.comboBox` and `.menu` become a `Spinner` on Android, nothing on iOS (workaround) |
| `aria-level` (with `role="heading"`) | Partial | `Semantics(headingLevel:)`; iOS `.header` trait, Android `setHeading()` (API 28+); the level itself reaches only the web (state) |
| `aria-posinset` / `aria-setsize` | Weak | none explicit; the Android bridge sets collection info on scrollables itself (workaround) |
| `aria-required` | None | `Semantics(isRequired:)` exists but neither mobile bridge reads it (workaround) |
| `aria-roledescription` | None | none (none) |
| `aria-controls` / `aria-owns` / `aria-flowto` | Weak | `controlsNodes` exists but neither mobile bridge reads it; `sortKey: OrdinalSortKey()` for reading order (workaround) |

## Roles

| ARIA | Fidelity | Flutter |
| --- | --- | --- |
| `button` | Exact | `Semantics(button: true)`; iOS `.button`, Android `Button` class (state) |
| `link` | Partial | `Semantics(link: true, linkUrl:)`; iOS `.link`; Android a `URLSpan` when `linkUrl` is set (state) |
| `checkbox` | Weak | `Semantics(checked:)`; Android `CheckBox` class; iOS button trait + value "1" / "0", which VoiceOver reads literally, no checkbox role (state / value) |
| `radio` / `radiogroup` | Partial | `Semantics(checked:, inMutuallyExclusiveGroup: true)`; Android `RadioButton` class, `SemanticsRole.radioGroup` becomes `RadioGroup`; iOS button + selected, no group (state) |
| `switch` | Exact | `Semantics(toggled:)`; Android `Switch` class; iOS a hidden native `UISwitch` proxy, so VoiceOver says switch (state) |
| `textbox` / `searchbox` | Partial | `Semantics(textField: true)`, which `TextField` sets; Android `EditText`, iOS a text-input proxy object; `inputType: SemanticsInputType.search` reaches only the web, the iOS bridge never sets the search field trait (state) |
| `combobox` / `listbox` / `option` | Weak | `SemanticsRole.comboBox`; Android `Spinner` class; iOS nothing (state / none) |
| `slider` | Exact | `Semantics(slider: true, value:)` + `onIncrease` / `onDecrease`; iOS `.adjustable`, Android `SeekBar` (state + action) |
| `spinbutton` | Weak | `SemanticsRole.spinButton` exists but does nothing on mobile; use the slider machinery (workaround) |
| `progressbar` | Partial | `SemanticsRole.progressBar`; Android `ProgressBar` class; iOS the value string only (state / value) |
| `heading` | Exact | `Semantics(header: true)` or `headingLevel:`; iOS `.header`, Android `setHeading()` (state) |
| `img` | Exact | `Semantics(image: true)`; iOS `.image`, Android `ImageView` class (state) |
| `list` / `listitem` | Weak | `SemanticsRole.list` / `.listItem`; Android `ListView` class, and scrollables get collection info from the bridge anyway; iOS nothing (state / none) |
| `table` / `grid` / `row` / `cell` | Weak | `SemanticsRole.table` / `.row` / `.cell` / `.columnHeader` exist; neither mobile bridge reads them (none) |
| `tablist` / `tab` / `tabpanel` | Weak | `SemanticsRole.tabBar` / `.tab` / `.tabPanel` exist; neither mobile bridge reads them; `selected` marks the active tab (workaround) |
| `menu` / `menuitem` | Weak | `SemanticsRole.menu` / `.menuItem` (+ checkbox and radio variants); Android `Spinner` and `MenuItem` classes; iOS nothing (state / none) |
| `dialog` / `alertdialog` | Weak | `SemanticsRole.dialog` / `.alertDialog` exist; neither mobile bridge reads them; `showDialog` sets `scopesRoute` + `namesRoute`, which announce the route name (workaround) |
| `alert` / `status` | Weak | `SemanticsRole.alert` / `.status` exist; neither mobile bridge reads them; `liveRegion: true` (polite only) or `SemanticsService.sendAnnouncement()` (workaround) |
| `tooltip` | Partial | `Semantics(tooltip:)`, which the `Tooltip` widget sets; appended to the iOS label, `setTooltipText()` on Android (API 28+) (value) |
| `group` / `region` | Partial | `MergeSemantics` merges children; `Semantics(container: true, label:)` adds a node boundary and a label without merging, but nothing announces it as a group; `SemanticsRole.region` reaches only the web (state) |
| `banner` / `navigation` / `main` / `contentinfo` | None | `SemanticsRole.main` / `.navigation` / `.complementary` / `.contentInfo` exist; neither mobile bridge reads them (none) |
| `separator` | None | none (none) |
| `presentation` / `none` | Exact | `ExcludeSemantics`; `BlockSemantics` for overlays (state) |
