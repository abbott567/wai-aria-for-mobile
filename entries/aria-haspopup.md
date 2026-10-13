# `aria-haspopup`

**On the web:** Tells the user that activating the control opens a menu, list or dialog.

A web screen reader said: "Options menu pop-up button"

**In short:** A control that opens a menu. Only system menus say so; everything else is a hint.

## What to ask for

### iOS

- **UIKit: Only by a workaround.** Use `UIMenu` on a button for the system announcement. For a custom popup, say "Opens a menu" in `accessibilityHint`. API: none; say it in `accessibilityHint`.
- **SwiftUI: Only by a workaround.** Use `Menu` for the system announcement, or a hint on a custom button. API: none; hint.

What the user hears with VoiceOver: "Options, Button, Pop-up button (a system Menu) or Options, Button, Opens a menu (a hint)"

### Android

- **Android Views: Only by a workaround.** Set the node's class name to `Spinner` for a drop-down list, or use `PopupMenu`. `setCanOpenPopup` is silent; put the outcome in the description. API: `setCanOpenPopup(true)` (API 19) exists but TalkBack 15 announces nothing for it (device test 25 Sep 2026), so hint.
- **Jetpack Compose: Only by a workaround.** Use `ExposedDropdownMenuBox` or `Role.DropdownList` on the trigger; otherwise say it in the content description. API: none.

What the user hears with TalkBack: "Options, button, with nothing about a popup"

### React Native

- **React Native: Only by a workaround.** Say it in `accessibilityHint`; no role or state carries it. API: none.

### Flutter

- **Flutter: Only by a workaround.** Use `SemanticsRole.comboBox` or `menu`, which Android speaks as a drop-down menu; on iOS put the outcome in the hint. API: none; `SemanticsRole.comboBox` and `.menu` become a `Spinner` on Android, nothing on iOS.

## Why

The web says "Options menu pop-up button". iOS says "Pop-up button" only for a system `Menu`, through a private trait; a custom button needs "Opens a menu" in its hint. Android's popup flag exists but TalkBack 17 announced nothing for it; a Compose dropdown trigger read as a plain button. Compose's `ExposedDropdownMenuBox` and the Spinner class name are the Android routes that do announce, as "drop-down menu".

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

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
