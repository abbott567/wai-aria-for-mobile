# `combobox` / `listbox` / `option`

**On the web:** A select control: a button that opens a list of options, one of which is chosen.

A web screen reader said: "United Kingdom Country pop-up button"

**In short:** A select control. Pop-up button on iOS, drop-down menu on Android, nothing on Flutter's iOS side.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Button with the value in its label, and a hint.** Make the trigger a button whose label carries the field name and the current value, for example "Country: United Kingdom", and set `accessibilityHint` to "Opens a list". A `UIMenu` on the button gives the behaviour but is not announced: VoiceOver read it as "Country: United Kingdom, button". Make each option a button with the `.selected` trait on the chosen one.

Docs: [accessibilityHint](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityhint), [UIMenu](https://developer.apple.com/documentation/uikit/uimenu), [UIAccessibilityTraits.selected](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/selected)

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use Picker with the menu style.** Use `Picker(...).pickerStyle(.menu)`. VoiceOver reads "Country, United Kingdom, button, pop-up button".

Docs: [Picker](https://developer.apple.com/documentation/swiftui/picker)

What the user hears with VoiceOver: "Country, United Kingdom, Button, Pop-up button"

### Android

#### Android Views

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use Spinner or the Spinner class name.** Use a `Spinner`, or set a custom trigger's node class name to `android.widget.Spinner`. TalkBack reads "drop-down menu" and offers "double-tap to change". Give each option a selected state.

Docs: [Spinner](https://developer.android.com/reference/android/widget/Spinner)

#### Jetpack Compose

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use ExposedDropdownMenuBox.** Use `ExposedDropdownMenuBox` with a read-only `TextField` as the anchor; TalkBack reads "United Kingdom, edit box, Country, drop-down menu".

Docs: [ExposedDropdownMenuBox](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

**Custom trigger.** Add `Modifier.semantics { role = Role.DropdownList }` to the trigger and make each option `selectable`.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role), [selectable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/selection/package-summary)

What the user hears with TalkBack: "United Kingdom, edit box, Country, drop-down menu"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Combobox role.** Set `role="combobox"` on the trigger; iOS speaks it as value text. Make the options selectable items.

Docs: [role](https://reactnative.dev/docs/accessibility#role)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Combo box role, with a hint for iOS.** Use `SemanticsRole.comboBox`; Android reads a spinner, iOS nothing, so add `hint: "Opens a list"`.

Docs: [SemanticsRole](https://api.flutter.dev/flutter/dart-ui/SemanticsRole.html), [SemanticsProperties.hint](https://api.flutter.dev/flutter/semantics/SemanticsProperties/hint.html)

## Why

The web says "United Kingdom Country pop-up button". iOS's `Picker` in menu style said "Country, United Kingdom, Button, Pop-up button". Android's exposed dropdown and the Spinner class name both said "drop-down menu" on TalkBack 17, where 15 said "drop down list". The options themselves are rows with a selected state; only React Native names listbox and option, and does nothing with them on iOS.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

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
Country, United Kingdom, Button, Pop-up button, Double-tap to activate the picker
Country: United Kingdom (UlKit), Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
28. combobox / listbox / option. Heading
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
United Kingdom. Edit box. Country. Drop-down menu
(hint) Double-tap to change.
Country (Views). Drop-down menu
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Country: United Kingdom (UIKit), Button" for a `UIButton` with a `UIMenu` of options, no pop-up wording
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Country, United Kingdom, Button, Pop-up button, Double-tap to activate the picker" for a `Picker` with `.menu` style
- **Android Views:** Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Sort order, drop down list" then "Double-tap to change" for a button whose node class name was set to `android.widget.Spinner`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Country (Views, Spinner class), drop-down menu" with the hint "Double-tap to change"; TalkBack 17 says drop-down menu where 15 said drop down list
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "Country (Views), drop-down menu" for a `Spinner` widget
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "United Kingdom, edit box, Country, drop-down menu" for an `ExposedDropdownMenuBox`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "United Kingdom Country pop-up button"

---

Sources and index: [Roles](../roles.md)
