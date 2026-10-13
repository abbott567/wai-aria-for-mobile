# `menu` / `menuitem`

**On the web:** A menu of commands, each a menu item.

A web screen reader said: "menu bar Edit; Cut menu item (1 of 3)"

**In short:** A menu. System menus are fine; custom ones lose the role on iOS and Android Views.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use UIMenu.** Attach a `UIMenu` to the button. VoiceOver reads "pop-up button" and, when opened, each item as a button.

Docs: [UIMenu](https://developer.apple.com/documentation/uikit/uimenu)

#### SwiftUI

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use Menu.** Use `Menu`; VoiceOver reads "Edit, button, pop-up button" and lands on "Cut, button" when opened.

Docs: [Menu](https://developer.apple.com/documentation/swiftui/menu)

What the user hears with VoiceOver: "Edit, Button, Pop-up button, then Cut, Button"

### Android

#### Android Views

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use PopupMenu.** Use `PopupMenu`. A custom menu has no class name, so say "menu" in the trigger's content description.

Docs: [PopupMenu](https://developer.android.com/reference/android/widget/PopupMenu)

#### Jetpack Compose

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use DropdownMenu.** Use `DropdownMenu` with `DropdownMenuItem`; TalkBack lands on the first item when opened. Add `Role.DropdownList` to a custom trigger.

Docs: [DropdownMenu](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)

What the user hears with TalkBack: "Edit, button, then Cut"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Menu roles.** Set `role="menu"` on the container and `"menuitem"` on items; iOS speaks them as value text.

Docs: [role](https://reactnative.dev/docs/accessibility#role)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Menu roles.** Use `SemanticsRole.menu` and `menuItem`; Android gets menu classes, iOS nothing.

Docs: [SemanticsRole](https://api.flutter.dev/flutter/dart-ui/SemanticsRole.html)

## Why

The web says "menu bar Edit" and "Cut menu item (1 of 3)". iOS's `Menu` said "Edit, Button, Pop-up button" and landed on "Cut, Button" when opened. Compose's dropdown trigger said "Edit, button" and landed on "Cut" with no role; its items are buttons, checkboxes or radio buttons by role. Nothing native says menu item.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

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
