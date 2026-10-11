# `menu` / `menuitem`

A menu. System menus are fine; custom ones lose the role on iOS and Android Views.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Weak | Partial | Partial | Weak | **Weak** |

## What the tests show

The web says "menu bar Edit" and "Cut menu item (1 of 3)". iOS's `Menu` said "Edit, Button, Pop-up button" and landed on "Cut, Button" when opened. Compose's dropdown trigger said "Edit, button" and landed on "Cut" with no role; its items are buttons, checkboxes or radio buttons by role. Nothing native says menu item.

## Screen reader output

Verbatim from the saved runs, section 37 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 37. menu and menuitem
menu bar Edit
Cut menu item (1 of 3)
Copy menu item (2 of 3)
Paste menu item (3 of 3)
end of menu bar
end of 37. menu and menuitem region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
menuitem, Heading 37. menu slash
Edit, Button, Pop-up button, Double-tap to activate the picker
[activation run on "Edit"]
[focused] Edit, Button, Pop-up button, Double-tap to activate the picker
[activated] Cut, Button
[moved away and back] Edit, Button, Pop-up button, Double-tap to activate the picker
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
37. menu / menuitem. Heading
£1.20. Row 2
£1.50. Row 3
(hint) Double-tap to activate.
Edit. Button
[activation run on "Edit"]
[focused] Edit. Button
[activated] (hint) Double-tap to activate.
Cut
```

## UIKit

**Rating: Weak.** Use `UIMenu` on a button; VoiceOver says pop-up button and reads the items as buttons.

API: `UIMenu` announces "pop-up button" then a list; custom `.button` rows in a `accessibilityContainerType` group (workaround)

## SwiftUI

**Rating: Weak.** Use `Menu`.

API: `Menu`; no trait for custom (state / none)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Edit, Button, Pop-up button, Double-tap to activate the picker" for a `Menu`
- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the `Menu` was followed by "Rename, Button", VoiceOver's cursor landing on the first item, which is spoken as a plain button
- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the Edit `Menu` was followed by "Cut, Button"

## Android Views

**Rating: Weak.** Use `PopupMenu`; a custom menu has no class name, so say "menu" in the trigger's description.

API: `PopupMenu` widget; no class for custom menus (workaround)

## Jetpack Compose

**Rating: Partial.** Use `DropdownMenu` with `DropdownMenuItem`; put `Role.DropdownList` on a custom trigger.

API: `Role.DropdownList` on an `ExposedDropdownMenuBox` anchor; `DropdownMenuItem` is `Role.Button`, its checkbox and radio variants `Role.Checkbox` / `Role.RadioButton`; `DropdownMenu` itself sets no role (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Edit, button" for the trigger; clicking it was followed by "Cut", the first `DropdownMenuItem`, spoken with no menu or item role

## React Native

**Rating: Partial.** Use `role="menu"` and `"menuitem"`; iOS speaks them as value text.

API: `role="menu"` / `accessibilityRole="menu"`; `role="menuitem"` / `accessibilityRole="menuitem"`; `menubar` too; all spoken as value text on iOS (state / value)

## Flutter

**Rating: Weak.** Use `SemanticsRole.menu` and `menuItem`; Android gets a spinner and menu item classes, iOS nothing.

API: `SemanticsRole.menu` / `.menuItem` (+ checkbox and radio variants); Android `Spinner` and `MenuItem` classes; iOS nothing (state / none)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "menu bar Edit", "Cut menu item (1 of 3)", "Copy menu item (2 of 3)", "Paste menu item (3 of 3)"

---

Sources and index: [Roles](../roles.md)
