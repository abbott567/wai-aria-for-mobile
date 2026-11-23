# To do

The MVP covers four attributes, on all six frameworks and the web: [`aria-label`](attributes/aria-label/README.md), [`aria-labelledby`](attributes/aria-labelledby/README.md), [`aria-hidden`](attributes/aria-hidden/README.md) and [`aria-checked`](attributes/aria-checked/README.md).

Everything below is not covered yet, on any framework. Each one is done for all six frameworks and the web together, through the four points of ["done"](CONTRIBUTING.md#what-done-means-for-one-attribute). Deprecated attributes and roles are left out.

What counts as common comes from the [HTTP Archive Web Almanac 2025](https://almanac.httparchive.org/en/2025/accessibility): its top 10 ARIA attributes and top 10 ARIA roles, by how many pages use them. The figure after each is the share of pages in its mobile crawl.

## Now: common attributes (7)

The rest of the top 10 attributes. The other three, `aria-label`, `aria-hidden` and `aria-labelledby`, are done.

- [ ] `aria-expanded` (38%)
- [ ] `aria-controls` (33%)
- [ ] `aria-live` (32%)
- [ ] `aria-current` (29%)
- [ ] `aria-haspopup` (25%)
- [ ] `aria-atomic` (18%)
- [ ] `aria-describedby` (17%)

## Next: common roles (13)

The top 10 roles, then three that are on almost every app screen. Web pages seldom give these as a role, because HTML elements such as `<h2>`, `<a>` and `<input type="checkbox">` already have them, so their figures are low.

- [ ] `button` (54%)
- [ ] `presentation` (42%)
- [ ] `dialog` (36%)
- [ ] `search` (24%)
- [ ] `navigation` (23%)
- [ ] `img` (23%)
- [ ] `main` (23%)
- [ ] `region` (20%)
- [ ] `group` (17%)
- [ ] `status` (15%)
- [ ] `heading` (6%)
- [ ] `link` (5%)
- [ ] `checkbox` (under 1%)

## Later

### Attributes (35)

- [ ] `aria-activedescendant`
- [ ] `aria-autocomplete`
- [ ] `aria-busy`
- [ ] `aria-colcount`
- [ ] `aria-colindex`
- [ ] `aria-colspan`
- [ ] `aria-details`
- [ ] `aria-disabled`
- [ ] `aria-errormessage`
- [ ] `aria-flowto`
- [ ] `aria-invalid`
- [ ] `aria-keyshortcuts`
- [ ] `aria-level`
- [ ] `aria-modal`
- [ ] `aria-multiline`
- [ ] `aria-multiselectable`
- [ ] `aria-orientation`
- [ ] `aria-owns`
- [ ] `aria-placeholder`
- [ ] `aria-posinset`
- [ ] `aria-pressed`
- [ ] `aria-readonly`
- [ ] `aria-relevant`
- [ ] `aria-required`
- [ ] `aria-roledescription`
- [ ] `aria-rowcount`
- [ ] `aria-rowindex`
- [ ] `aria-rowspan`
- [ ] `aria-selected`
- [ ] `aria-setsize`
- [ ] `aria-sort`
- [ ] `aria-valuemax`
- [ ] `aria-valuemin`
- [ ] `aria-valuenow`
- [ ] `aria-valuetext`

### Roles (68)

Grouped as the [specification](https://www.w3.org/TR/wai-aria-1.2/#roles_categorization) groups them. `separator` is in two groups, as it is there. The abstract roles are left out, as they are not for use in content.

#### Widgets (17)

- [ ] `gridcell`
- [ ] `menuitem`
- [ ] `menuitemcheckbox`
- [ ] `menuitemradio`
- [ ] `option`
- [ ] `progressbar`
- [ ] `radio`
- [ ] `scrollbar`
- [ ] `searchbox`
- [ ] `separator` (when it can be focused)
- [ ] `slider`
- [ ] `spinbutton`
- [ ] `switch`
- [ ] `tab`
- [ ] `tabpanel`
- [ ] `textbox`
- [ ] `treeitem`

#### Composite widgets (9)

- [ ] `combobox`
- [ ] `grid`
- [ ] `listbox`
- [ ] `menu`
- [ ] `menubar`
- [ ] `radiogroup`
- [ ] `tablist`
- [ ] `tree`
- [ ] `treegrid`

#### Document structure (34)

- [ ] `application`
- [ ] `article`
- [ ] `blockquote`
- [ ] `caption`
- [ ] `cell`
- [ ] `code`
- [ ] `columnheader`
- [ ] `definition`
- [ ] `deletion`
- [ ] `document`
- [ ] `emphasis`
- [ ] `feed`
- [ ] `figure`
- [ ] `generic`
- [ ] `insertion`
- [ ] `list`
- [ ] `listitem`
- [ ] `math`
- [ ] `meter`
- [ ] `none`
- [ ] `note`
- [ ] `paragraph`
- [ ] `row`
- [ ] `rowgroup`
- [ ] `rowheader`
- [ ] `separator` (when it cannot be focused)
- [ ] `strong`
- [ ] `subscript`
- [ ] `superscript`
- [ ] `table`
- [ ] `term`
- [ ] `time`
- [ ] `toolbar`
- [ ] `tooltip`

#### Landmarks (4)

- [ ] `banner`
- [ ] `complementary`
- [ ] `contentinfo`
- [ ] `form`

#### Live regions (4)

- [ ] `alert`
- [ ] `log`
- [ ] `marquee`
- [ ] `timer`

#### Windows (1)

- [ ] `alertdialog`
