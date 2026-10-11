# `aria-modal`

Keeping the screen reader inside a dialog. Exact on iOS, by component on Android.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Weak | Weak | Weak | Weak | **Weak** |

## What the tests show

The web dialog announced "Delete this item? web dialogue with 4 items". The SwiftUI sheet announced its heading, "Delete this item?, Heading", and Compose's `AlertDialog` its title. iOS has a real modal trait for custom overlays; Android relies on the dialog components, and a custom overlay has to hide what is behind it. Where focus lands after the dialog closes also differs: iOS can place it, Compose cannot reliably.

## Screen reader output

Verbatim from the saved runs, section 14 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 14. aria-modal
A button that opens a modal dialog.
Delete item button
end of 14. aria-modal region
[activation run on "Delete item"]
[focused] Delete item button
[activated] Delete this item? web dialogue with 4 items Cancel button
[moved away and back] Cancel button
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
14. aria-modal, Heading.
A sheet is modal already; custom overlays use the is Modal trait
Delete item, Button
[activation run on "Delete item"]
[focused] Delete item, Button
[activated] Delete this item?, Heading
[moved away and back] Delete item, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
14. aria-modal. Heading
AlertDialog traps focus
(hint) Double-tap to activate.
Delete item. Button
[activation run on "Delete item"]
[focused] Delete item. Button
[activated] Delete this item?
```

## UIKit

**Rating: Exact.** Set `accessibilityViewIsModal = true` on the overlay and post `.screenChanged` with the first element.

API: `accessibilityViewIsModal = true` (state)

## SwiftUI

**Rating: Exact.** Prefer `.sheet`, `.alert` or `.confirmationDialog`, which are modal already. For a custom overlay add the `.isModal` trait.

API: `.accessibilityAddTraits(.isModal)`; presented sheets and alerts are modal already (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Delete item was followed by "Delete this item?, Heading", focus landing on the sheet's heading

## Android Views

**Rating: Weak.** Use `Dialog` or `AlertDialog`. For a custom overlay set `importantForAccessibility` to `noHideDescendants` on everything behind it.

API: none; hide the background with `noHideDescendants` or use a `Dialog` window (workaround)

## Jetpack Compose

**Rating: Weak.** Use `Dialog` or `AlertDialog`, which trap focus. `paneTitle` on custom content names it but traps nothing and was not announced on open.

API: `Dialog` / `AlertDialog` trap focus; `paneTitle` on a custom pane names it but does not trap (workaround)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: clicking Delete item was followed by "Delete this item?", the `AlertDialog` title, with focus moved into the dialog

## React Native

**Rating: Weak.** Use the `Modal` component. `accessibilityViewIsModal` reaches iOS only.

API: `accessibilityViewIsModal`, iOS only (state / none)

## Flutter

**Rating: Weak.** Use `showDialog`, which sets `scopesRoute` and `namesRoute` and blocks what is behind. `BlockSemantics` does the same for a custom overlay.

API: `BlockSemantics` / `ModalBarrier` hide what is behind, as `showDialog` does; `scopesRoute` + `namesRoute` name the route (workaround)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Delete item button"
- Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after activating Delete item, "Delete this item? web dialogue with 4 items Cancel button"

---

Sources and index: [Appt accessibility-modal](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-modal), [States and properties](../states-and-properties.md)
