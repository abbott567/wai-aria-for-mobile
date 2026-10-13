# Quick reference

Can the web behaviour be asked for on each platform? Yes means a dedicated API that sounds the same; "yes, differently" means it exists but through a value string or an action, or drops something; workaround means no API, only a convention; no means nothing carries it. Each row links to the page with the exact ask.

## States and properties

| ARIA | What it does on the web | iOS (UIKit / SwiftUI) | Android (Views / Compose) | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [`aria-label`](entries/aria-label.md) | Gives an element a name that replaces its content. A screen reader says the name and the role. | Yes / Yes | Yes / Yes | Yes | Yes |
| [`aria-labelledby`](entries/aria-labelledby.md) | Names an element from the text of another element, such as a visible label beside a field. | Workaround / Yes | Yes / No | No | No |
| [`aria-describedby`](entries/aria-describedby.md) | Attaches extra text to an element, read after its name and role: help text, a hint, or a note. | Yes, differently / Yes, differently | Workaround / Workaround | Yes, differently | Yes, differently |
| [`aria-hidden`](entries/aria-hidden.md) | Removes decoration from the screen reader entirely. | Yes / Yes | Yes / Yes | Yes | Yes |
| [`aria-expanded`](entries/aria-expanded.md) | Tells the user whether a disclosure or menu button is open, and announces the change when it opens. | Yes, differently / Yes, differently | Yes, differently / Yes, differently | Yes, differently | No |
| [`aria-checked`](entries/aria-checked.md) | The checked, unchecked or mixed state of a checkbox-like control, announced on focus and on change. | Yes, differently / Yes, differently | Yes / Yes, differently | Yes, differently | Workaround |
| [`aria-selected`](entries/aria-selected.md) | Marks the selected item in a set such as tabs or options. | Yes / Yes | Yes / Yes | Yes | Yes |
| [`aria-pressed`](entries/aria-pressed.md) | Marks a toggle button as pressed, so the user hears a button with an on/off state rather than a checkbox. | Yes, differently / Yes, differently | Yes, differently / Yes, differently | Yes, differently | Yes, differently |
| [`aria-disabled`](entries/aria-disabled.md) | Marks a control as disabled while leaving it in the reading order. | Yes / Yes | Yes / Yes | Yes | Yes |
| [`aria-current`](entries/aria-current.md) | Marks the current item in a set, such as the current page in navigation, with a word for what kind of current it is. | Yes, differently / Yes, differently | Yes, differently / Yes, differently | Yes, differently | Yes, differently |
| [`aria-busy`](entries/aria-busy.md) | Marks a region as loading so a screen reader can wait or say busy. | Workaround / Workaround | Workaround / Workaround | Yes, differently | Workaround |
| [`aria-invalid` + `aria-errormessage`](entries/aria-invalid.md) | Marks a field as invalid and, with aria-errormessage, links the error text to it. | Workaround / Workaround | Yes / Yes | Workaround | Workaround |
| [`aria-live` (+ `aria-atomic`, `aria-relevant`)](entries/aria-live.md) | A region whose changes are announced without moving focus, politely or assertively. | Workaround / Workaround | Yes / Yes | Workaround | Workaround |
| [`aria-modal`](entries/aria-modal.md) | Keeps the screen reader inside a dialog so the page behind it cannot be reached. | Yes / Yes | Workaround / Workaround | Workaround | Workaround |
| [`aria-valuenow` / `valuemin` / `valuemax` / `valuetext`](entries/aria-valuenow.md) | The current, minimum and maximum value of a slider or similar, with optional text for the value. | Yes, differently / Yes, differently | Yes / Yes | Yes, differently | Yes, differently |
| [`aria-haspopup`](entries/aria-haspopup.md) | Tells the user that activating the control opens a menu, list or dialog. | Workaround / Workaround | Workaround / Workaround | Workaround | Workaround |
| [`aria-level` (with `role="heading"`)](entries/aria-level.md) | The level of a heading, so headings read as a hierarchy. | Yes, differently / Yes, differently | Yes, differently / Yes, differently | Yes, differently | Yes, differently |
| [`aria-posinset` / `aria-setsize`](entries/aria-posinset.md) | An item's position in a set and the size of the set, such as 2 of 10. | No / No | Yes / Yes | No | Workaround |
| [`aria-required`](entries/aria-required.md) | Marks a field as required. | No / No | No / No | No | No |
| [`aria-roledescription`](entries/aria-roledescription.md) | Replaces the role word with a custom one, such as slide instead of region. | No / No | Yes / No | No | No |
| [`aria-controls` / `aria-owns` / `aria-flowto`](entries/aria-controls.md) | Says that one element controls another, such as a button and the panel it opens; also owns and flowto for other relationships. | Workaround / Workaround | Workaround / Workaround | No | Workaround |

## Roles

| ARIA | What it does on the web | iOS (UIKit / SwiftUI) | Android (Views / Compose) | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [`button`](entries/button.md) | A control that performs an action when activated. | Yes / Yes | Yes / Yes | Yes | Yes |
| [`link`](entries/link.md) | A control that navigates somewhere. | Yes / Yes | Yes, differently / Workaround | Yes | Yes, differently |
| [`checkbox`](entries/checkbox.md) | A control with a checked, unchecked or mixed state. | Yes, differently / Yes, differently | Yes / Yes, differently | Yes, differently | Workaround |
| [`radio` / `radiogroup`](entries/radio.md) | One choice from a set, inside a named group. | Workaround / Workaround | Yes / Yes | Yes, differently | Yes, differently |
| [`switch`](entries/switch.md) | An on/off control. | Yes, differently / Yes | Yes / Yes | Yes | Yes |
| [`textbox` / `searchbox`](entries/textbox.md) | A text field, or a search field when the purpose is search. | Yes / Yes | Yes, differently / Yes, differently | Yes | Yes, differently |
| [`combobox` / `listbox` / `option`](entries/combobox.md) | A select control: a button that opens a list of options, one of which is chosen. | Workaround / Yes, differently | Yes, differently / Yes, differently | Yes, differently | Workaround |
| [`slider`](entries/slider.md) | A control for choosing a value in a range by moving along it. | Yes / Yes | Yes / Yes | Yes | Yes |
| [`spinbutton`](entries/spinbutton.md) | A numeric field stepped up and down with buttons or keys. | Yes, differently / Yes, differently | Workaround / Yes, differently | Yes, differently | Workaround |
| [`progressbar`](entries/progressbar.md) | Shows how far a task has got, or that it is running with no known end. | Yes, differently / Yes, differently | Yes / Yes | Yes, differently | Yes, differently |
| [`heading`](entries/heading.md) | A heading, used to navigate the page by structure. | Yes / Yes | Yes / Yes | Yes | Yes |
| [`img`](entries/img.md) | An image with a text description, or marked decorative. | Yes / Yes | Yes / Yes | Yes | Yes |
| [`list` / `listitem`](entries/list.md) | A list of items, announced with its size and each item's position. | Workaround / Workaround | Yes / Yes | Workaround | Workaround |
| [`table` / `grid` / `row` / `cell`](entries/table.md) | A table whose cells are read with their row and column headers. | Workaround / Workaround | Yes, differently / Yes, differently | Workaround | Workaround |
| [`tablist` / `tab` / `tabpanel`](entries/tablist.md) | A set of tabs, the selected one shown with its panel. | Yes, differently / Yes, differently | Yes, differently / Yes, differently | Yes, differently | Workaround |
| [`menu` / `menuitem`](entries/menu.md) | A menu of commands, each a menu item. | Workaround / Workaround | Workaround / Yes, differently | Yes, differently | Workaround |
| [`dialog` / `alertdialog`](entries/dialog.md) | A dialog, or an alert dialog that needs a response. | Yes, differently / Yes, differently | Yes, differently / Yes, differently | Yes, differently | Workaround |
| [`alert` / `status`](entries/alert.md) | A message announced at once (alert) or when convenient (status), without moving focus. | Workaround / Workaround | Yes / Yes | Workaround | Workaround |
| [`tooltip`](entries/tooltip.md) | Extra text shown on hover or focus and read as the control's description. | Workaround / Workaround | Yes, differently / Workaround | Workaround | Yes, differently |
| [`group` / `region`](entries/group.md) | A named group of related controls, or a named region of the page. | Yes, differently / Yes, differently | Yes, differently / Yes, differently | Yes, differently | Yes, differently |
| [`banner` / `navigation` / `main` / `contentinfo`](entries/landmarks.md) | Page regions a screen reader can jump between: banner, navigation, main, content info. | No / No | Workaround / Workaround | No | No |
| [`separator`](entries/separator.md) | A divider between sections. | No / No | No / No | No | No |
| [`presentation` / `none`](entries/presentation.md) | Removes an element's role while keeping its content. | Yes / Yes | Yes / Yes | Yes | Yes |
