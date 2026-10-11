# States and properties

21 ARIA states and properties that matter on mobile. Only 4 map exactly on every platform; 6 rate None because at least one platform has nothing. Each platform line carries its own rating and the entry rating is the worst of them. See `README.md` for the mechanism tags and fidelity scale.

| Entry | Fidelity | In short |
| --- | --- | --- |
| [`aria-label`](entries/aria-label.md) | Exact | A name that replaces the content. Exact everywhere, with one Compose trap. |
| [`aria-labelledby`](entries/aria-labelledby.md) | None | Naming one element from another. Real on Android Views and SwiftUI, absent on Compose, React Native's iOS side and Flutter. |
| [`aria-describedby`](entries/aria-describedby.md) | Weak | Extra text read after the name. Hints everywhere, custom content on iOS, and nothing clean on Android. |
| [`aria-hidden`](entries/aria-hidden.md) | Exact | Hiding decoration from the screen reader. Exact everywhere. |
| [`aria-expanded`](entries/aria-expanded.md) | None | A control that reports expanded or collapsed. Value text on iOS, actions on Android, nothing on Flutter's iOS side. |
| [`aria-checked`](entries/aria-checked.md) | Weak | A checked state. Real on Android Views and the web; a switch on iOS; silent when unchecked in Compose. |
| [`aria-selected`](entries/aria-selected.md) | Exact | A selected state. Exact everywhere. |
| [`aria-pressed`](entries/aria-pressed.md) | Partial | A toggle button. Every platform folds it into checked or switch machinery. |
| [`aria-disabled`](entries/aria-disabled.md) | Exact | A disabled control that stays in the reading order. Exact everywhere, with one UIKit question. |
| [`aria-current`](entries/aria-current.md) | Partial | The current item in a set. Selection stands in; the kind of current is lost. |
| [`aria-busy`](entries/aria-busy.md) | Weak | A busy region. Nothing native; say it in the text. |
| [`aria-invalid` + `aria-errormessage`](entries/aria-invalid.md) | Weak | An invalid field with an error. Native on Android, by value on iOS, missing in React Native. |
| [`aria-live` (+ `aria-atomic`, `aria-relevant`)](entries/aria-live.md) | Weak | Announcing a change without moving focus. Real regions on Android; announcements on iOS. |
| [`aria-modal`](entries/aria-modal.md) | Weak | Keeping the screen reader inside a dialog. Exact on iOS, by component on Android. |
| [`aria-valuenow` / `valuemin` / `valuemax` / `valuetext`](entries/aria-valuenow.md) | Partial | A range value. Exact on Android, value text on iOS. |
| [`aria-haspopup`](entries/aria-haspopup.md) | Weak | A control that opens a menu. Only system menus say so; everything else is a hint. |
| [`aria-level` (with `role="heading"`)](entries/aria-level.md) | Partial | Heading levels. Headings everywhere, levels nowhere audible. |
| [`aria-posinset` / `aria-setsize`](entries/aria-posinset.md) | None | Position in a set. Android only. |
| [`aria-required`](entries/aria-required.md) | None | A required field. Nothing native; put it in the label. |
| [`aria-roledescription`](entries/aria-roledescription.md) | None | A custom role word. Android Views only. |
| [`aria-controls` / `aria-owns` / `aria-flowto`](entries/aria-controls.md) | None | Relationships between elements. Nothing native; reading order is the nearest tool. |
