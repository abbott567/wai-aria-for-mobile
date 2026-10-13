# States and properties

21 ARIA states and properties that matter on mobile. Only 4 map exactly on every platform; 6 rate None because at least one platform has nothing. Each platform line carries its own rating and the entry rating is the worst of them. See `README.md` for the mechanism tags and fidelity scale.

| ARIA | What it does on the web | In short |
| --- | --- | --- |
| [`aria-label`](entries/aria-label.md) | Gives an element a name that replaces its content. A screen reader says the name and the role. | A name that replaces the content. Exact everywhere, with one Compose trap. |
| [`aria-labelledby`](entries/aria-labelledby.md) | Names an element from the text of another element, such as a visible label beside a field. | Naming one element from another. Real on Android Views and SwiftUI, absent on Compose, React Native's iOS side and Flutter. |
| [`aria-describedby`](entries/aria-describedby.md) | Attaches extra text to an element, read after its name and role: help text, a hint, or a note. | Extra text read after the name. Hints everywhere, custom content on iOS, and nothing clean on Android. |
| [`aria-hidden`](entries/aria-hidden.md) | Removes decoration from the screen reader entirely. | Hiding decoration from the screen reader. Exact everywhere. |
| [`aria-expanded`](entries/aria-expanded.md) | Tells the user whether a disclosure or menu button is open, and announces the change when it opens. | A control that reports expanded or collapsed. Value text on iOS, actions on Android, nothing on Flutter's iOS side. |
| [`aria-checked`](entries/aria-checked.md) | The checked, unchecked or mixed state of a checkbox-like control, announced on focus and on change. | A checked state. Real on Android Views and the web; a switch on iOS; silent when unchecked in Compose. |
| [`aria-selected`](entries/aria-selected.md) | Marks the selected item in a set such as tabs or options. | A selected state. Exact everywhere. |
| [`aria-pressed`](entries/aria-pressed.md) | Marks a toggle button as pressed, so the user hears a button with an on/off state rather than a checkbox. | A toggle button. Every platform folds it into checked or switch machinery. |
| [`aria-disabled`](entries/aria-disabled.md) | Marks a control as disabled while leaving it in the reading order. | A disabled control that stays in the reading order. Exact everywhere, with one UIKit question. |
| [`aria-current`](entries/aria-current.md) | Marks the current item in a set, such as the current page in navigation, with a word for what kind of current it is. | The current item in a set. Selection stands in; the kind of current is lost. |
| [`aria-busy`](entries/aria-busy.md) | Marks a region as loading so a screen reader can wait or say busy. | A busy region. Nothing native; say it in the text. |
| [`aria-invalid` + `aria-errormessage`](entries/aria-invalid.md) | Marks a field as invalid and, with aria-errormessage, links the error text to it. | An invalid field with an error. Native on Android, by value on iOS, missing in React Native. |
| [`aria-live` (+ `aria-atomic`, `aria-relevant`)](entries/aria-live.md) | A region whose changes are announced without moving focus, politely or assertively. | Announcing a change without moving focus. Real regions on Android; announcements on iOS. |
| [`aria-modal`](entries/aria-modal.md) | Keeps the screen reader inside a dialog so the page behind it cannot be reached. | Keeping the screen reader inside a dialog. Exact on iOS, by component on Android. |
| [`aria-valuenow` / `valuemin` / `valuemax` / `valuetext`](entries/aria-valuenow.md) | The current, minimum and maximum value of a slider or similar, with optional text for the value. | A range value. Exact on Android, value text on iOS. |
| [`aria-haspopup`](entries/aria-haspopup.md) | Tells the user that activating the control opens a menu, list or dialog. | A control that opens a menu. Only system menus say so; everything else is a hint. |
| [`aria-level` (with `role="heading"`)](entries/aria-level.md) | The level of a heading, so headings read as a hierarchy. | Heading levels. Headings everywhere; the level is spoken only on SwiftUI, and only with both modifiers. |
| [`aria-posinset` / `aria-setsize`](entries/aria-posinset.md) | An item's position in a set and the size of the set, such as 2 of 10. | Position in a set. Android only. |
| [`aria-required`](entries/aria-required.md) | Marks a field as required. | A required field. Nothing native; put it in the label. |
| [`aria-roledescription`](entries/aria-roledescription.md) | Replaces the role word with a custom one, such as slide instead of region. | A custom role word. Android Views only. |
| [`aria-controls` / `aria-owns` / `aria-flowto`](entries/aria-controls.md) | Says that one element controls another, such as a button and the panel it opens; also owns and flowto for other relationships. | Relationships between elements. Nothing native; reading order is the nearest tool. |
