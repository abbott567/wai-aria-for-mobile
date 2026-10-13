# `menu` / `menuitem`

**On the web:** A menu of commands, each a menu item.

A web screen reader said: "menu bar Edit; Cut menu item (1 of 3)"

**In short:** A menu. System menus are fine; custom ones lose the role on iOS and Android Views.

## What to ask for

### iOS

- **UIKit: Only by a workaround.** Use `UIMenu` on a button; VoiceOver says pop-up button and reads the items as buttons. API: `UIMenu` announces "pop-up button" then a list; custom `.button` rows in a `accessibilityContainerType` group.
- **SwiftUI: Only by a workaround.** Use `Menu`. API: `Menu`; no trait for custom.

What the user hears with VoiceOver: "Edit, Button, Pop-up button, then Cut, Button"

### Android

- **Android Views: Only by a workaround.** Use `PopupMenu`; a custom menu has no class name, so say "menu" in the trigger's description. API: `PopupMenu` widget; no class for custom menus.
- **Jetpack Compose: Yes, with a difference.** Use `DropdownMenu` with `DropdownMenuItem`; put `Role.DropdownList` on a custom trigger. API: `Role.DropdownList` on an `ExposedDropdownMenuBox` anchor; `DropdownMenuItem` is `Role.Button`, its checkbox and radio variants `Role.Checkbox` / `Role.RadioButton`; `DropdownMenu` itself sets no role.

What the user hears with TalkBack: "Edit, button, then Cut"

### React Native

- **React Native: Yes, with a difference.** Use `role="menu"` and `"menuitem"`; iOS speaks them as value text. API: `role="menu"` / `accessibilityRole="menu"`; `role="menuitem"` / `accessibilityRole="menuitem"`; `menubar` too; all spoken as value text on iOS.

### Flutter

- **Flutter: Only by a workaround.** Use `SemanticsRole.menu` and `menuItem`; Android gets a spinner and menu item classes, iOS nothing. API: `SemanticsRole.menu` / `.menuItem` (+ checkbox and radio variants); Android `Spinner` and `MenuItem` classes; iOS nothing.

## Why

The web says "menu bar Edit" and "Cut menu item (1 of 3)". iOS's `Menu` said "Edit, Button, Pop-up button" and landed on "Cut, Button" when opened. Compose's dropdown trigger said "Edit, button" and landed on "Cut" with no role; its items are buttons, checkboxes or radio buttons by role. Nothing native says menu item.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Weak | Partial | Partial | Weak | **Weak** |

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

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Edit, Button, Pop-up button, Double-tap to activate the picker" for a `Menu`
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the `Menu` was followed by "Rename, Button", VoiceOver's cursor landing on the first item, which is spoken as a plain button
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the Edit `Menu` was followed by "Cut, Button"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Edit, button" for the trigger; clicking it was followed by "Cut", the first `DropdownMenuItem`, spoken with no menu or item role
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "menu bar Edit", "Cut menu item (1 of 3)", "Copy menu item (2 of 3)", "Paste menu item (3 of 3)"

---

Sources and index: [Roles](../roles.md)
