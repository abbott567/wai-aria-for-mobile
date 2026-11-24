# To do

Five attributes are done, on all six frameworks and the web: [`aria-label`](dist/attributes/aria-label/README.md), [`aria-labelledby`](dist/attributes/aria-labelledby/README.md), [`aria-hidden`](dist/attributes/aria-hidden/README.md), [`aria-checked`](dist/attributes/aria-checked/README.md) and [`aria-expanded`](dist/attributes/aria-expanded/README.md).

Everything below is not covered yet, on any framework. Each one is done for all six frameworks and the web together, through the four points of ["done"](CONTRIBUTING.md#what-done-means-for-one-attribute). Deprecated attributes and roles are left out.

What counts as common comes from the [HTTP Archive Web Almanac 2025](https://almanac.httparchive.org/en/2025/accessibility): its top 10 ARIA attributes and top 10 ARIA roles, by how many pages use them. The figure after each is the share of pages in its mobile crawl.

## Now: common attributes (6)

The rest of the top 10 attributes. The other four, `aria-label`, `aria-hidden`, `aria-labelledby` and `aria-expanded`, are done.

- [ ] `aria-controls` (33%)
- [ ] `aria-live` (32%)
- [ ] `aria-current` (29%)
- [ ] `aria-haspopup` (25%)
- [ ] `aria-atomic` (18%)
- [ ] `aria-describedby` (17%)

## Next (17)

The top 10 roles, then the ones just outside the top 10 that go with them: the three tab roles, and `aria-modal`, which goes with `dialog`. Then three roles that are on almost every app screen. Web pages seldom give these as a role, because HTML elements such as `<h2>`, `<a>` and `<input type="checkbox">` already have them, so their figures are low.

### Roles (16)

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
- [ ] `tablist` (11%)
- [ ] `tab` (10%)
- [ ] `tabpanel` (10%)
- [ ] `heading` (6%)
- [ ] `link` (5%)
- [ ] `checkbox` (under 1%)

### Attributes (1)

- [ ] `aria-modal` (15%)

## Later

### Attributes (34)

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

### Roles (65)

Grouped as the [specification](https://www.w3.org/TR/wai-aria-1.2/#roles_categorization) groups them. `separator` is in two groups, as it is there. The abstract roles are left out, as they are not for use in content.

#### Widgets (15)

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
- [ ] `textbox`
- [ ] `treeitem`

#### Composite widgets (8)

- [ ] `combobox`
- [ ] `grid`
- [ ] `listbox`
- [ ] `menu`
- [ ] `menubar`
- [ ] `radiogroup`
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

## In the apps and pages

Not about any one attribute. Found when the repo was audited on 24 November 2026.

- [ ] Take the spaces used as gaps out of the text in the Views, Compose and Flutter apps (`"Amount "`, `" in pounds"`, `" New"`, `" Featured item"`), and set the elements apart with spacing. A space is part of the text a screen reader is given, so every screen changed has to be tested again.
- [ ] Point the Jetpack Compose "Docs" links at the API they name. Most go to the package's summary page.
- [ ] Give the Views app's arrow the same direction as the other apps': right when collapsed, down when expanded. It points down, then up.
