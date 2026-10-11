# Ratings matrix

Every per-platform fidelity rating on one page, generated from `data/`. The last column is the derived entry rating. For review: a cell that looks wrong is edited in the YAML under that platform's `fidelity` key, then `python3 build.py`.

## States and properties

| ARIA | UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Entry |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `aria-label` | Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |
| `aria-labelledby` | Weak | Exact | Exact | None | None | None | **None** |
| `aria-describedby` | Partial | Partial | Weak | Weak | Partial | Partial | **Weak** |
| `aria-hidden` | Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |
| `aria-expanded` | Partial | Partial | Partial | Partial | Partial | None | **None** |
| `aria-checked` | Partial | Partial | Exact | Partial | Partial | Weak | **Weak** |
| `aria-selected` | Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |
| `aria-pressed` | Partial | Partial | Partial | Partial | Partial | Partial | **Partial** |
| `aria-disabled` | Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |
| `aria-current` | Partial | Partial | Partial | Partial | Partial | Partial | **Partial** |
| `aria-busy` | Weak | Weak | Weak | Weak | Partial | Weak | **Weak** |
| `aria-invalid` + `aria-errormessage` | Weak | Weak | Exact | Exact | Weak | Weak | **Weak** |
| `aria-live` (+ `aria-atomic`, `aria-relevant`) | Weak | Weak | Exact | Exact | Weak | Weak | **Weak** |
| `aria-modal` | Exact | Exact | Weak | Weak | Weak | Weak | **Weak** |
| `aria-valuenow` / `valuemin` / `valuemax` / `valuetext` | Partial | Partial | Exact | Exact | Partial | Partial | **Partial** |
| `aria-haspopup` | Weak | Weak | Weak | Weak | Weak | Weak | **Weak** |
| `aria-level` (with `role="heading"`) | Partial | Partial | Partial | Partial | Partial | Partial | **Partial** |
| `aria-posinset` / `aria-setsize` | None | None | Exact | Exact | None | Weak | **None** |
| `aria-required` | None | None | None | None | None | None | **None** |
| `aria-roledescription` | None | None | Exact | None | None | None | **None** |
| `aria-controls` / `aria-owns` / `aria-flowto` | Weak | Weak | Weak | Weak | None | Weak | **None** |

## Roles

| ARIA | UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Entry |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `button` | Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |
| `link` | Exact | Exact | Partial | Weak | Exact | Partial | **Weak** |
| `checkbox` | Partial | Partial | Exact | Partial | Partial | Weak | **Weak** |
| `radio` / `radiogroup` | Weak | Weak | Exact | Exact | Partial | Partial | **Weak** |
| `switch` | Partial | Exact | Exact | Exact | Exact | Exact | **Partial** |
| `textbox` / `searchbox` | Exact | Exact | Partial | Partial | Exact | Partial | **Partial** |
| `combobox` / `listbox` / `option` | Weak | Partial | Partial | Partial | Partial | Weak | **Weak** |
| `slider` | Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |
| `spinbutton` | Partial | Partial | Weak | Partial | Partial | Weak | **Weak** |
| `progressbar` | Partial | Partial | Exact | Exact | Partial | Partial | **Partial** |
| `heading` | Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |
| `img` | Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |
| `list` / `listitem` | Weak | Weak | Exact | Exact | Weak | Weak | **Weak** |
| `table` / `grid` / `row` / `cell` | Weak | Weak | Partial | Partial | Weak | Weak | **Weak** |
| `tablist` / `tab` / `tabpanel` | Partial | Partial | Partial | Partial | Partial | Weak | **Weak** |
| `menu` / `menuitem` | Weak | Weak | Weak | Partial | Partial | Weak | **Weak** |
| `dialog` / `alertdialog` | Partial | Partial | Partial | Partial | Partial | Weak | **Weak** |
| `alert` / `status` | Weak | Weak | Exact | Exact | Weak | Weak | **Weak** |
| `tooltip` | Weak | Weak | Partial | Weak | Weak | Partial | **Weak** |
| `group` / `region` | Partial | Partial | Partial | Partial | Partial | Partial | **Partial** |
| `banner` / `navigation` / `main` / `contentinfo` | None | None | Weak | Weak | None | None | **None** |
| `separator` | None | None | None | None | None | None | **None** |
| `presentation` / `none` | Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |
