# Android Views

Every entry's Android Views line, generated from `data/`. See `README.md` for the tags and the fidelity scale.

## States and properties

| ARIA | Fidelity | Android Views |
| --- | --- | --- |
| `aria-label` | Exact | `contentDescription` (state) |
| `aria-labelledby` | Exact | `labelFor` / `setLabeledBy()` (ref) |
| `aria-describedby` | Weak | none; append to `contentDescription` (workaround) |
| `aria-hidden` | Exact | `importantForAccessibility = no` / `noHideDescendants` (state) |
| `aria-expanded` | Partial | `ACTION_EXPAND` / `ACTION_COLLAPSE` handled in `performAccessibilityAction`, which TalkBack 17 speaks as a state on focus but not on change; add `setStateDescription` (API 30, a compat extra before) to have the change announced, accepting a doubled state on focus (action + value) |
| `aria-checked` | Exact | `isCheckable` + `isChecked` on the node (state) |
| `aria-selected` | Exact | `isSelected` (state) |
| `aria-pressed` | Partial | `isChecked` on a checkable node, or `stateDescription` (state / value) |
| `aria-disabled` | Exact | `isEnabled = false` (state) |
| `aria-current` | Partial | `isSelected` (state) |
| `aria-busy` | Weak | none (workaround) |
| `aria-invalid` + `aria-errormessage` | Exact | `setError()` (API 21) + `setContentInvalid(true)` (API 19) on the node; `TextInputLayout.error` (state) |
| `aria-live` (+ `aria-atomic`, `aria-relevant`) | Exact | `setAccessibilityLiveRegion(POLITE / ASSERTIVE)` (state) |
| `aria-modal` | Weak | none; hide the background with `noHideDescendants` or use a `Dialog` window (workaround) |
| `aria-valuenow` / `valuemin` / `valuemax` / `valuetext` | Exact | `setRangeInfo(RangeInfoCompat)` (state) |
| `aria-haspopup` | Weak | `setCanOpenPopup(true)` (API 19) exists but TalkBack 15 announces nothing for it (device test 25 Sep 2026), so hint (state / workaround) |
| `aria-level` (with `role="heading"`) | Partial | `setAccessibilityHeading(true)` (API 28, a compat extra before), no level (state) |
| `aria-posinset` / `aria-setsize` | Exact | `setCollectionInfo()` + `setCollectionItemInfo()` (state) |
| `aria-required` | None | none known (workaround) |
| `aria-roledescription` | Exact | `setRoleDescription()`, a compat extra that TalkBack reads; there is no framework API (state) |
| `aria-controls` / `aria-owns` / `aria-flowto` | Weak | `accessibilityTraversalAfter` / `Before` (workaround) |

## Roles

| ARIA | Fidelity | Android Views |
| --- | --- | --- |
| `button` | Exact | `className = Button::class.java.name` on the node; `Button` widget sets it (state) |
| `link` | Partial | none as a class; `setRoleDescription("Link")` or `URLSpan` in a `TextView` for inline links (value) |
| `checkbox` | Exact | `className = CheckBox::class.java.name` + `isCheckable` + `isChecked` (state) |
| `radio` / `radiogroup` | Exact | `className = RadioButton::class.java.name` + `isChecked`; `RadioGroup` widget for the group (state) |
| `switch` | Exact | `className = Switch::class.java.name` + `isCheckable` + `isChecked` (state) |
| `textbox` / `searchbox` | Partial | `className = EditText::class.java.name`; `isEditable`; no search variant (state) |
| `combobox` / `listbox` / `option` | Partial | `className = Spinner::class.java.name` for the trigger, which TalkBack 15 announces as "Drop down list" with a "Double-tap to change" hint (device test 25 Sep 2026); `ListView` + `isSelected` items for the list (state) |
| `slider` | Exact | `className = SeekBar::class.java.name` + `setRangeInfo()` + `ACTION_SET_PROGRESS` (state + action) |
| `spinbutton` | Weak | none; `NumberPicker` widget, or `setRangeInfo()` + role description (workaround) |
| `progressbar` | Exact | `className = ProgressBar::class.java.name` + `setRangeInfo()` (state) |
| `heading` | Exact | `setAccessibilityHeading(true)` (state) |
| `img` | Exact | `className = ImageView::class.java.name` (state) |
| `list` / `listitem` | Exact | `className = ListView::class.java.name` / `RecyclerView`; `setCollectionInfo()` on the container, `setCollectionItemInfo()` on rows (state) |
| `table` / `grid` / `row` / `cell` | Partial | `className = GridView::class.java.name`; `setCollectionInfo(rows, cols)` + `setCollectionItemInfo(row, col, heading)` (state) |
| `tablist` / `tab` / `tabpanel` | Partial | `className = TabWidget::class.java.name` or `TabLayout`; items use `isSelected` (state) |
| `menu` / `menuitem` | Weak | `PopupMenu` widget; no class for custom menus (workaround) |
| `dialog` / `alertdialog` | Partial | `AlertDialog` / `DialogFragment`, which set `className = AlertDialog`; `setPaneTitle()` (API 28, a compat extra before) on custom; TalkBack speaks the title once when the pane appears, never when focus enters it, and at launch the activity title wins over it (device test 25 Sep 2026) (state) |
| `alert` / `status` | Exact | `setAccessibilityLiveRegion(ASSERTIVE)` for alert, `POLITE` for status; `announceForAccessibility()` (state) |
| `tooltip` | Partial | `tooltipText` (API 26); TalkBack 17 speaks it after the role on focus and offers a long-press hint (value) |
| `group` / `region` | Partial | `setScreenReaderFocusable(true)` + `contentDescription` on the `ViewGroup` merges; a `ViewGroup` with a `contentDescription` announces nothing as focus enters its children (device test 25 Sep 2026); `setPaneTitle()` for a region is spoken once when the pane appears, not on entry (state) |
| `banner` / `navigation` / `main` / `contentinfo` | Weak | none; `setPaneTitle()` is the nearest thing (workaround) |
| `separator` | None | none; dividers are `importantForAccessibility = no` (none) |
| `presentation` / `none` | Exact | `importantForAccessibility = no` (state) |
