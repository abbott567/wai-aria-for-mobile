# `aria-haspopup`

**On the web:** Tells the user that activating the control opens a menu, list or dialog.

A web screen reader said: "Options menu pop-up button"

**In short:** A control that opens a menu. Only system menus say so; everything else is a hint.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use a system menu.** Attach a `UIMenu` to the button. VoiceOver reads "pop-up button" and the items as buttons.

Docs: [UIMenu](https://developer.apple.com/documentation/uikit/uimenu)

**Say it in the hint.** For a custom popup, set `accessibilityHint` to "Opens a menu". VoiceOver reads it after the role.

Docs: [accessibilityHint](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityhint)

#### SwiftUI

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use Menu.** Use `Menu`; VoiceOver reads "pop-up button".

Docs: [Menu](https://developer.apple.com/documentation/swiftui/menu)

**Say it in the hint.** For a custom popup add `.accessibilityHint("Opens a menu")`.

Docs: [accessibilityHint](https://developer.apple.com/documentation/swiftui/view/accessibilityhint(_:))

What the user hears with VoiceOver: "Options, Button, Pop-up button (a system Menu) or Options, Button, Opens a menu (a hint)"

### Android

#### Android Views

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use a Spinner class name or PopupMenu.** Set the trigger's node class name to `android.widget.Spinner`, or use `PopupMenu`; TalkBack reads "drop-down menu" and offers "double-tap to change". `setCanOpenPopup(true)` is silent, so do not rely on it; otherwise say "opens a menu" in the content description.

Docs: [Spinner](https://developer.android.com/reference/android/widget/Spinner), [PopupMenu](https://developer.android.com/reference/android/widget/PopupMenu), [AccessibilityNodeInfoCompat.setCanOpenPopup](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setCanOpenPopup(boolean))

#### Jetpack Compose

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use ExposedDropdownMenuBox or the dropdown role.** Use `ExposedDropdownMenuBox`, or add `Modifier.semantics { role = Role.DropdownList }` to the trigger; TalkBack reads "drop-down menu". For anything else, say "opens a menu" in the content description.

Docs: [ExposedDropdownMenuBox](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)

What the user hears with TalkBack: "Options, button, with nothing about a popup"

### React Native

#### React Native

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Say it in the hint.** Add `accessibilityHint="Opens a menu"`. No role or state carries this.

Docs: [accessibilityHint](https://reactnative.dev/docs/accessibility#accessibilityhint)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Combo box or menu role for Android, hint for iOS.** Use `SemanticsRole.comboBox` or `menu`, which Android reads as a drop-down menu, and pass `hint: "Opens a menu"` for iOS.

Docs: [SemanticsRole](https://api.flutter.dev/flutter/dart-ui/SemanticsRole.html), [SemanticsProperties.hint](https://api.flutter.dev/flutter/semantics/SemanticsProperties/hint.html)

## Why

The web says "Options menu pop-up button". iOS says "Pop-up button" only for a system `Menu`, through a private trait; a custom button needs "Opens a menu" in its hint. Android's popup flag exists but TalkBack 17 announced nothing for it; a Compose dropdown trigger read as a plain button. Compose's `ExposedDropdownMenuBox` and the Spinner class name are the Android routes that do announce, as "drop-down menu".

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Weak | Weak | Weak | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 16 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 16. aria-haspopup
A button that opens a menu.
Options menu pop-up button
end of 16. aria-haspopup region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
16. aria-haspopup, Heading
No API; system Menu says pop-up button, custom uses a hint
Options (system Menu), Button, Pop-up button, Double-tap to activate the picker
Options (custom, hint), Button, Opens a menu
[activation run on "Options (system Menu)"]
[focused] Options (system Menu), Button, Pop-up button, Double-tap to activate the picker
[activated] Rename, Button
[moved away and back] Options (system Menu), Button, Pop-up button, Double-tap to activate the picker
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
16. aria-haspopup. Heading
Compose: none. Views: setCanOpenPopup (silent)
(hint) Double-tap to activate.
Options. Button
(hint) Double-tap to activate.
OPTIONS (VIEWS, CANOPENPOPUP). Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Options (system Menu), Button, Pop-up button, Double-tap to activate the picker" for a `Menu`; "Options (custom, hint), Button, Opens a menu" for a button with a hint
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the system `Menu` moved the cursor to "Rename, Button"
- **Android Views:** Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Filters, button" then "Double-tap to activate" for a button with `setCanOpenPopup(true)`, identical to a plain button
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Options, button" for the trigger of a `DropdownMenu`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Options menu pop-up button"

---

Sources and index: [States and properties](../states-and-properties.md)
