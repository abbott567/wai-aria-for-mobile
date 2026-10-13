# `combobox` / `listbox` / `option`

**On the web:** A select control: a button that opens a list of options, one of which is chosen.

A web screen reader said: "United Kingdom Country pop-up button"

**In short:** A select control. Pop-up button on iOS, drop-down menu on Android, nothing on Flutter's iOS side.

## What to ask for

### iOS

- **UIKit: Only by a workaround.** Use a button that presents a picker, with `UIMenu` for the system pop-up announcement; otherwise say "opens a list" in the hint. API: none; `UIPickerView` or a presented list of `.button` rows; say "pop-up button" in a hint.
- **SwiftUI: Yes, with a difference.** Use `Picker` with `.pickerStyle(.menu)`. API: `Picker` with `.menu` style announces "pop-up button".

What the user hears with VoiceOver: "Country, United Kingdom, Button, Pop-up button"

### Android

- **Android Views: Yes, with a difference.** Use `Spinner`, or set a custom trigger's class name to `Spinner`. API: `className = Spinner::class.java.name` for the trigger, which TalkBack 15 announces as "Drop down list" with a "Double-tap to change" hint (device test 25 Sep 2026); `ListView` + `isSelected` items for the list.
- **Jetpack Compose: Yes, with a difference.** Use `ExposedDropdownMenuBox`, or `Role.DropdownList` on the trigger. API: `Role.DropdownList` on the trigger, as `ExposedDropdownMenuBox` does; `Modifier.selectable()` items in a `LazyColumn`.

What the user hears with TalkBack: "United Kingdom, edit box, Country, drop-down menu"

### React Native

- **React Native: Yes, with a difference.** Use `role="combobox"` or `accessibilityRole="combobox"`; iOS speaks it as value text. API: `role="combobox"` / `accessibilityRole="combobox"`, spoken as value text on iOS; `accessibilityRole="dropdownlist"` exists too; `role="option"` is accepted, `"listbox"` is not.

### Flutter

- **Flutter: Only by a workaround.** Use `SemanticsRole.comboBox`; Android gets a spinner, iOS nothing, so give the iOS side a hint. API: `SemanticsRole.comboBox`; Android `Spinner` class; iOS nothing.

## Why

The web says "United Kingdom Country pop-up button". iOS's `Picker` in menu style said "Country, United Kingdom, Button, Pop-up button". Android's exposed dropdown and the Spinner class name both said "drop-down menu" on TalkBack 17, where 15 said "drop down list". The options themselves are rows with a selected state; only React Native names listbox and option, and does nothing with them on iOS.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Partial | Partial | Partial | Partial | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 28 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 28. combobox, listbox, option
Country
United Kingdom Country pop-up button
end of 28. combobox, listbox, option region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
28. combobox slash listbox slash option, Heading
Picker with menu style
Country, United Kingdom, Button, Pop-up button, Double-tap to activate the picker
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
28. combobox / listbox / option. Heading
Compose: ExposedDropdownMenuBox, Role.DropdownList. Views: Spinner class name
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
United Kingdom. Edit box. Country. Drop-down menu
(hint) Double-tap to change.
COUNTRY (VIEWS, SPINNER CLASS). Drop-down menu
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Country, United Kingdom, Button, Pop-up button, Double-tap to activate the picker" for a `Picker` with `.menu` style
- **Android Views:** Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Sort order, drop down list" then "Double-tap to change" for a button whose node class name was set to `android.widget.Spinner`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Country (Views, Spinner class), drop-down menu" with the hint "Double-tap to change"; TalkBack 17 says drop-down menu where 15 said drop down list
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "United Kingdom, edit box, Country, drop-down menu" for an `ExposedDropdownMenuBox`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "United Kingdom Country pop-up button"

---

Sources and index: [Roles](../roles.md)
