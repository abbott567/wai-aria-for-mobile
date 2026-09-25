# React Native

Every entry's React Native line, generated from `data/`. See `README.md` for the tags and the fidelity scale.

## States and properties

| ARIA | Fidelity | React Native |
| --- | --- | --- |
| `aria-label` | Exact | `aria-label` / `accessibilityLabel` (state) |
| `aria-labelledby` | None | `aria-labelledby` / `accessibilityLabelledBy`, Android only (ref / none) |
| `aria-describedby` | Partial | `accessibilityHint` (value) |
| `aria-hidden` | Exact | `aria-hidden`; `accessibilityElementsHidden` on iOS, `importantForAccessibility` on Android (state) |
| `aria-expanded` | Partial | `aria-expanded` / `accessibilityState={{ expanded }}`; on iOS RN appends "expanded" / "collapsed" to the value string (state / value) |
| `aria-checked` | Partial | `aria-checked` / `accessibilityState={{ checked }}` (state) |
| `aria-selected` | Exact | `aria-selected` / `accessibilityState={{ selected }}` (state) |
| `aria-pressed` | Partial | `accessibilityRole="togglebutton"` + `accessibilityState={{ checked }}` (state) |
| `aria-disabled` | Exact | `aria-disabled` / `accessibilityState={{ disabled }}` (state) |
| `aria-current` | Partial | `accessibilityState={{ selected }}` (state) |
| `aria-busy` | Partial | `aria-busy` / `accessibilityState={{ busy }}`; on iOS RN appends "busy" to the value string (state / value) |
| `aria-invalid` + `aria-errormessage` | Weak | none; no error-message prop exists in the current docs or types (workaround) |
| `aria-live` (+ `aria-atomic`, `aria-relevant`) | Weak | `aria-live` / `accessibilityLiveRegion`, Android only (state / none) |
| `aria-modal` | Weak | `accessibilityViewIsModal`, iOS only (state / none) |
| `aria-valuenow` / `valuemin` / `valuemax` / `valuetext` | Partial | `aria-valuenow` etc. / `accessibilityValue={{ min, max, now, text }}` (state) |
| `aria-haspopup` | Weak | none (workaround) |
| `aria-level` (with `role="heading"`) | Partial | `accessibilityRole="header"`, no level (state) |
| `aria-posinset` / `aria-setsize` | None | none (none) |
| `aria-required` | None | none (workaround) |
| `aria-roledescription` | None | none; `role` and `accessibilityRole` are both closed sets (none) |
| `aria-controls` / `aria-owns` / `aria-flowto` | None | none (none) |

## Roles

| ARIA | Fidelity | React Native |
| --- | --- | --- |
| `button` | Exact | `role="button"` / `accessibilityRole="button"` (state) |
| `link` | Exact | `role="link"` / `accessibilityRole="link"` (state) |
| `checkbox` | Partial | `role="checkbox"` / `accessibilityRole="checkbox"` + `accessibilityState={{ checked }}`; no iOS trait, RN speaks "checkbox" as value text (state / value) |
| `radio` / `radiogroup` | Partial | `role="radio"` / `accessibilityRole="radio"` + `accessibilityState={{ checked }}`; `role="radiogroup"` / `accessibilityRole="radiogroup"`; both spoken as value text on iOS (state / value) |
| `switch` | Exact | `role="switch"` / `accessibilityRole="switch"` + `accessibilityState={{ checked }}`; on iOS RN applies the private switch trait (state) |
| `textbox` / `searchbox` | Exact | `accessibilityRole="search"` for search (`role="searchbox"` gets no iOS trait); no `textbox` value, `TextInput` provides it (state) |
| `combobox` / `listbox` / `option` | Partial | `role="combobox"` / `accessibilityRole="combobox"`, spoken as value text on iOS; `accessibilityRole="dropdownlist"` exists too; `role="option"` is accepted, `"listbox"` is not (state / value) |
| `slider` | Exact | `accessibilityRole="adjustable"` (`role="slider"` gets no iOS trait) + `accessibilityValue={{ min, max, now }}` + `accessibilityActions` increment / decrement (state + action) |
| `spinbutton` | Partial | `role="spinbutton"` / `accessibilityRole="spinbutton"`; spoken as value text on iOS, no trait (state / value) |
| `progressbar` | Partial | `role="progressbar"` / `accessibilityRole="progressbar"` + `accessibilityValue`; on iOS this is the updates-frequently trait plus "progress bar" as value text (state / value) |
| `heading` | Exact | `role="heading"` / `accessibilityRole="header"` (state) |
| `img` | Exact | `role="img"` / `accessibilityRole="image"` (state) |
| `list` / `listitem` | Weak | `role="list"` / `accessibilityRole="list"` and `role="listitem"`, Android only; nothing on iOS (state / none) |
| `table` / `grid` / `row` / `cell` | Weak | `role="grid"` / `accessibilityRole="grid"` adds in-grid and out-of-grid announcements on Android; `role="table"`, `"row"`, `"cell"` accepted, no iOS trait (state / none) |
| `tablist` / `tab` / `tabpanel` | Partial | `accessibilityRole="tabbar"` maps to the iOS tab bar trait; `role="tablist"` / `accessibilityRole="tablist"` and `role="tab"` / `accessibilityRole="tab"` + `accessibilityState={{ selected }}` are spoken as value text on iOS; `role="tabpanel"` is accepted and does nothing (state / value) |
| `menu` / `menuitem` | Partial | `role="menu"` / `accessibilityRole="menu"`; `role="menuitem"` / `accessibilityRole="menuitem"`; `menubar` too; all spoken as value text on iOS (state / value) |
| `dialog` / `alertdialog` | Partial | `role="dialog"` / `"alertdialog"`, no iOS trait; `accessibilityRole` has only `"alert"`, spoken as value text on iOS; `Modal` component, `accessibilityViewIsModal` on iOS (state / value) |
| `alert` / `status` | Weak | `role="alert"` / `accessibilityRole="alert"`, spoken as "alert" value text on iOS; `role="status"` accepted, nothing on iOS; `accessibilityLiveRegion` Android only; `AccessibilityInfo.announceForAccessibility()` (state / workaround) |
| `tooltip` | Weak | `role="tooltip"` accepted, no iOS trait; `accessibilityHint` (workaround) |
| `group` / `region` | Partial | `accessible={true}` + `accessibilityLabel` to merge; `role="group"` and `"region"` accepted, no iOS trait (state) |
| `banner` / `navigation` / `main` / `contentinfo` | None | `role="banner"`, `"navigation"`, `"main"`, `"contentinfo"` all accepted, no iOS trait; `accessibilityRole="toolbar"` is spoken as value text on iOS (state / none) |
| `separator` | None | `role="separator"` accepted, no `accessibilityRole` value (none) |
| `presentation` / `none` | Exact | `role="none"` / `accessibilityRole="none"`; `accessible={false}` (state) |
