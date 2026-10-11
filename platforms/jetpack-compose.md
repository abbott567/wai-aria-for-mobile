# Jetpack Compose

Every entry's Jetpack Compose line, generated from `data/`. See `README.md` for the tags and the fidelity scale.

## States and properties

| ARIA | Fidelity | Jetpack Compose |
| --- | --- | --- |
| `aria-label` | Exact | `clearAndSetSemantics { contentDescription }` to replace the name; plain `semantics { contentDescription }` on a merged node is spoken in addition to the children's text (state) |
| `aria-labelledby` | None | none; Appt confirms there is no way to link a label to another composable and points to an open Google issue (none) |
| `aria-describedby` | Weak | none; Appt's sample puts the hint in `semantics { contentDescription }`, which is read as part of the name, not after a pause (workaround) |
| `aria-hidden` | Exact | `semantics { hideFromAccessibility() }`; `contentDescription = null` on an `Image` (state) |
| `aria-expanded` | Partial | `semantics { expand {} collapse {} }`, which TalkBack 17 speaks as a state on focus but not on change; add `stateDescription` to have the change announced, accepting a doubled state on focus (action + value) |
| `aria-checked` | Partial | `Modifier.toggleable()` or `semantics { toggleableState }`; on TalkBack 17 the unchecked state is silent and a toggle gives only a beep, unlike a native `CheckBox` (state) |
| `aria-selected` | Exact | `Modifier.selectable()` or `semantics { selected }` (state) |
| `aria-pressed` | Partial | `Modifier.toggleable(role = Role.Checkbox)`, which is what Material 3's `IconToggleButton` uses (state) |
| `aria-disabled` | Exact | `semantics { disabled() }` (state) |
| `aria-current` | Partial | `semantics { selected }` (state) |
| `aria-busy` | Weak | none (workaround) |
| `aria-invalid` + `aria-errormessage` | Exact | `semantics { error("...") }` + `TextField(isError = true)` (state) |
| `aria-live` (+ `aria-atomic`, `aria-relevant`) | Exact | `semantics { liveRegion = LiveRegionMode.Polite }` (state) |
| `aria-modal` | Weak | `Dialog` / `AlertDialog` trap focus; `paneTitle` on a custom pane names it but does not trap (workaround) |
| `aria-valuenow` / `valuemin` / `valuemax` / `valuetext` | Exact | `Modifier.progressSemantics(value, range)` or `semantics { progressBarRangeInfo }`; `setProgress` action (state + action) |
| `aria-haspopup` | Weak | none (workaround) |
| `aria-level` (with `role="heading"`) | Partial | `semantics { heading() }`, no level (state) |
| `aria-posinset` / `aria-setsize` | Exact | `semantics { collectionInfo; collectionItemInfo }` (state) |
| `aria-required` | None | none (workaround) |
| `aria-roledescription` | None | none; there is no role-description semantics property and `Role` is a closed set (none) |
| `aria-controls` / `aria-owns` / `aria-flowto` | Weak | `semantics { isTraversalGroup = true; traversalIndex }` (workaround) |

## Roles

| ARIA | Fidelity | Jetpack Compose |
| --- | --- | --- |
| `button` | Exact | `Modifier.clickable(role = Role.Button)` or `semantics { role = Role.Button }` (state) |
| `link` | Weak | none in `Role`; `LinkAnnotation.Url` in an `AnnotatedString` for inline links (compose-ui 1.7.0+) (state / none) |
| `checkbox` | Partial | `Modifier.toggleable(role = Role.Checkbox)`; on TalkBack 17 the unchecked state is silent and a toggle gives only a beep, where the Views `CheckBox` says "not ticked" (state) |
| `radio` / `radiogroup` | Exact | `Modifier.selectable(role = Role.RadioButton)`; `Modifier.selectableGroup()` on the parent (state) |
| `switch` | Exact | `Modifier.toggleable(role = Role.Switch)` (state) |
| `textbox` / `searchbox` | Partial | `BasicTextField` / `TextField` set `editableText` semantics; no search variant (state) |
| `combobox` / `listbox` / `option` | Partial | `Role.DropdownList` on the trigger, as `ExposedDropdownMenuBox` does; `Modifier.selectable()` items in a `LazyColumn` (state) |
| `slider` | Exact | `Slider`; `Modifier.progressSemantics(value, range)` + `semantics { setProgress {} }` (state + action) |
| `spinbutton` | Partial | `Role.ValuePicker`, which expects scroll events; `progressSemantics` + `setProgress` (state + action) |
| `progressbar` | Exact | `Modifier.progressSemantics(value)`; `progressSemantics()` with no value for indeterminate (state) |
| `heading` | Exact | `semantics { heading() }` (state) |
| `img` | Exact | `Image(contentDescription = ...)` or `semantics { role = Role.Image }` (state) |
| `list` / `listitem` | Exact | `LazyColumn` sets `collectionInfo`; `semantics { collectionInfo; collectionItemInfo }` on custom (state) |
| `table` / `grid` / `row` / `cell` | Partial | `LazyVerticalGrid` sets `collectionInfo`; `collectionItemInfo` for cells (state) |
| `tablist` / `tab` / `tabpanel` | Partial | `Modifier.selectable(role = Role.Tab)`; `Tab` composable sets it; `selectableGroup()` on the row (state) |
| `menu` / `menuitem` | Partial | `Role.DropdownList` on an `ExposedDropdownMenuBox` anchor; `DropdownMenuItem` is `Role.Button`, its checkbox and radio variants `Role.Checkbox` / `Role.RadioButton`; `DropdownMenu` itself sets no role (state) |
| `dialog` / `alertdialog` | Partial | `AlertDialog` / `Dialog`; `Modifier.semantics { paneTitle = "..." }` for custom (state) |
| `alert` / `status` | Exact | `semantics { liveRegion = LiveRegionMode.Assertive }` / `.Polite` (state) |
| `tooltip` | Weak | `TooltipBox` / `PlainTooltip`; no semantics role (workaround) |
| `group` / `region` | Partial | `Modifier.semantics { isTraversalGroup = true }` keeps children together without merging; `semantics(mergeDescendants = true) {}` merges; `paneTitle` for a region (state) |
| `banner` / `navigation` / `main` / `contentinfo` | Weak | none; `paneTitle` (workaround) |
| `separator` | None | `HorizontalDivider` has no semantics (none) |
| `presentation` / `none` | Exact | `clearAndSetSemantics {}` on a container to drop its own semantics (state) |
