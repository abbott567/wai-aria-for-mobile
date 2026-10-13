# Roles

23 entries covering the ARIA roles most likely to come up in a mobile annotation. 5 map exactly on every platform; 11 rate Weak, mostly because iOS has no role for them. Same layout and tags as `states-and-properties.md`; see `README.md` for the mechanism tags and fidelity scale. Appt's [accessibility-role](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-role) folder covers the concept generically (UIKit traits, Android `className` or role description, RN `accessibilityRole`) but does not list roles one by one.

How each platform carries a role:

- **UIKit** has `accessibilityTraits`, a small set of flags (`.button`, `.link`, `.header`, `.image`, `.adjustable`, `.searchField`, `.tabBar`, `.toggleButton`, and so on). Most ARIA roles have no trait; the role comes from using the matching system control, or is lost.
- **SwiftUI** uses the same traits through `.accessibilityAddTraits()`, plus a few role-shaped modifiers (`.accessibilityHeading()`, `.accessibilityRepresentation {}`). Its trait set also has `.isStaticText`, `.isSummaryElement`, `.isSearchField`, `.isTabBar`, `.isModal`, `.startsMediaSession`, `.allowsDirectInteraction` and `.causesPageTurn`; only the search field, tab bar and modal ones line up with anything in ARIA.
- **Android Views** reads the role from the node's `className`. Set it to the class of the nearest framework widget (`Button::class.java.name`) or fall back to `setRoleDescription()` for free text. `setCollectionInfo()`, `setHeading()` and `setLiveRegion()` carry the structural roles.
- **Jetpack Compose** has `Role`, a closed set: `Button`, `Checkbox`, `Switch`, `RadioButton`, `Tab`, `Image`, `DropdownList`, `ValuePicker`, `Carousel`. Nine in the current source; Appt lists the first eight and `Carousel` is the newest. Anything else is a semantics property (`heading()`, `collectionInfo`, `progressBarRangeInfo`, `paneTitle`) or nothing.
- **React Native** has `role` (web names, newer) and `accessibilityRole` (RN names, older). Both are closed sets: `role` accepts the full WAI-ARIA role list, `accessibilityRole` a list of 39 platform-flavoured names. On iOS only button, link, image, header, search, adjustable, switch, tab bar, text, summary, keyboard key and progress bar produce a UIKit trait. RN speaks a further set of roles as value text on iOS (checkbox, radio, tab, tablist, menu, combobox, spinbutton, alert, toolbar and a few more), and every other role does nothing there. The trait table is keyed by the old names, so `role="slider"` and `role="searchbox"` get no iOS trait where `accessibilityRole="adjustable"` and `"search"` do. The `role` value is given first where the two differ.
- **Flutter** has the most ARIA-shaped vocabulary of any platform here: a `SemanticsRole` enum of 33 values (tabs, tables, menus, dialogs, landmarks, tooltip, status, alert) plus flag properties (`button`, `link`, `header`, `image`, `textField`, `slider`, `checked`, `toggled`). But on 25 September 2026 the iOS bridge ignored `SemanticsRole` entirely and the Android bridge used it for six roles (progress bar, combo box, menu, list, radio group, menu item). That Android mapping is recent: a progress-bar mapping landed in the engine in March 2026 and the rest on 16 June 2026, so older engines ignore roles on Android too; a slider role was added and reverted in September 2026. Everything else the screen reader hears comes from the flags. The Flutter line gives the Dart API, then what each bridge makes of it.

| ARIA | What it does on the web | In short |
| --- | --- | --- |
| [`button`](entries/button.md) | A control that performs an action when activated. | A button. Exact everywhere. |
| [`link`](entries/link.md) | A control that navigates somewhere. | A link. Exact on iOS and React Native; inline only on Android. |
| [`checkbox`](entries/checkbox.md) | A control with a checked, unchecked or mixed state. | A checkbox. Exact in Android Views and, with a state description, in Compose; a switch on iOS. |
| [`radio` / `radiogroup`](entries/radio.md) | One choice from a set, inside a named group. | Radio buttons and their group. Exact on Android; buttons with selection on iOS. |
| [`switch`](entries/switch.md) | An on/off control. | A switch. Exact everywhere except custom UIKit. |
| [`textbox` / `searchbox`](entries/textbox.md) | A text field, or a search field when the purpose is search. | Text and search fields. Fields everywhere; only iOS and the web distinguish search. |
| [`combobox` / `listbox` / `option`](entries/combobox.md) | A select control: a button that opens a list of options, one of which is chosen. | A select control. Pop-up button on iOS, drop-down menu on Android, nothing on Flutter's iOS side. |
| [`slider`](entries/slider.md) | A control for choosing a value in a range by moving along it. | A slider. Exact everywhere. |
| [`spinbutton`](entries/spinbutton.md) | A numeric field stepped up and down with buttons or keys. | A numeric stepper. Two buttons on iOS, a slider on Compose, a number field on the web. |
| [`progressbar`](entries/progressbar.md) | Shows how far a task has got, or that it is running with no known end. | A progress bar. Role spoken on Android and the web, not on iOS. |
| [`heading`](entries/heading.md) | A heading, used to navigate the page by structure. | A heading. Exact everywhere, without levels. |
| [`img`](entries/img.md) | An image with a text description, or marked decorative. | An image. Exact everywhere. |
| [`list` / `listitem`](entries/list.md) | A list of items, announced with its size and each item's position. | A list. Android announces it; iOS never does. |
| [`table` / `grid` / `row` / `cell`](entries/table.md) | A table whose cells are read with their row and column headers. | A table. Row and column on Android, nothing on iOS, header association nowhere. |
| [`tablist` / `tab` / `tabpanel`](entries/tablist.md) | A set of tabs, the selected one shown with its panel. | Tabs. Position and selection everywhere; a panel role nowhere. |
| [`menu` / `menuitem`](entries/menu.md) | A menu of commands, each a menu item. | A menu. System menus are fine; custom ones lose the role on iOS and Android Views. |
| [`dialog` / `alertdialog`](entries/dialog.md) | A dialog, or an alert dialog that needs a response. | A dialog. Titles announced everywhere; the word dialog only on the web. |
| [`alert` / `status`](entries/alert.md) | A message announced at once (alert) or when convenient (status), without moving focus. | Alerts and status messages. Live regions on Android, announcements on iOS. |
| [`tooltip`](entries/tooltip.md) | Extra text shown on hover or focus and read as the control's description. | A tooltip. The hint on iOS, the tooltip text on Android Views, nothing elsewhere. |
| [`group` / `region`](entries/group.md) | A named group of related controls, or a named region of the page. | Grouping. A named container on iOS, a merged element everywhere, no group word on Android. |
| [`banner` / `navigation` / `main` / `contentinfo`](entries/landmarks.md) | Page regions a screen reader can jump between: banner, navigation, main, content info. | Landmarks. Web only. |
| [`separator`](entries/separator.md) | A divider between sections. | A separator. Web only, and that is fine. |
| [`presentation` / `none`](entries/presentation.md) | Removes an element's role while keeping its content. | Removing a role. Hide the element instead. |
