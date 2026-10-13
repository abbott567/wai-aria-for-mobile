# `aria-describedby`

**On the web:** Attaches extra text to an element, read after its name and role: help text, a hint, or a note.

A web screen reader said: "Open report, opens in a new window, button"

**In short:** Extra text read after the name. Hints everywhere, custom content on iOS, and nothing clean on Android.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Hint for action help.** Set `accessibilityHint` to the description, for example "Opens in a new window". VoiceOver reads it after the name and role and a short pause: "Open report, button, opens in a new window". Users can switch hints off, so do not put essential information here.

Docs: [accessibilityHint](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityhint)

**Custom content for text that must be heard.** Implement `UIAccessibilityCustomContentProvider` on the element and return an `AXCustomContent` with the description and `importance = .high`. VoiceOver reads it inline before the role, "Open report, note, opens in a new window, button", and it cannot be switched off.

Docs: [UIAccessibilityCustomContentProvider](https://developer.apple.com/documentation/accessibility/axcustomcontentprovider), [AXCustomContent](https://developer.apple.com/documentation/accessibility/axcustomcontent)

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Hint for action help.** Add `.accessibilityHint("Opens in a new window")`. VoiceOver reads it after the role and a pause; users can switch hints off.

Docs: [accessibilityHint](https://developer.apple.com/documentation/swiftui/view/accessibilityhint(_:))

**Custom content for text that must be heard.** Add `.accessibilityCustomContent("Note", "Opens in a new window", importance: .high)`. VoiceOver reads the label and text inline before the role and the user cannot switch it off. The label you give it ("Note") is spoken too, so choose it carefully.

Docs: [accessibilityCustomContent](https://developer.apple.com/documentation/swiftui/view/accessibilitycustomcontent(_:_:importance:))

What the user hears with VoiceOver: "Open report, Button, Opens in a new window"

### Android

#### Android Views

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Put the description in the content description.** There is no described-by relationship in Android Views. Append the description to the element's `contentDescription` after the name, for example "Open report, opens in a new window", or for a text field put it in the hint text. TalkBack reads it as part of the name.

Docs: [View.setContentDescription](https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence))

#### Jetpack Compose

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Write the description into the control's name.** Compose has no described-by relationship, and merging a visible description with a `Button` does not work, because a button keeps its own node: TalkBack read "Opens in a new window" and "Open report, button" as two elements. For a control, use `Modifier.clearAndSetSemantics { contentDescription = "Open report, opens in a new window"; role = Role.Button }` so the name and description read once. For a text field, put the description in the `label` or supporting text.

Docs: [Button](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [clearAndSetSemantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)

What the user hears with TalkBack: "Open report, opens in a new window, button (the description written into the name)"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Set the hint.** Add `accessibilityHint="Opens in a new window"`. On iOS it is read after the role as a hint; on Android it is appended to the description.

Docs: [accessibilityHint](https://reactnative.dev/docs/accessibility#accessibilityhint)

### Flutter

#### Flutter

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Set the hint.** Pass `hint: "Opens in a new window"` to `Semantics`. iOS reads it as a hint after the role; Android joins it after the label. If it must be part of the name on both, use `tooltip:` instead, which is appended to the label.

Docs: [SemanticsProperties.hint](https://api.flutter.dev/flutter/semantics/SemanticsProperties/hint.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html), [SemanticsProperties.tooltip](https://api.flutter.dev/flutter/semantics/SemanticsProperties/tooltip.html)

## Why

The web read the description between the name and the role: "Open report, opens in a new window, button". iOS has two routes. A hint is read after the role and a pause, "Open report, Button, Opens in a new window", and users can switch hints off. Custom content with high importance is read inline before the role, "Open report, Note, Opens in a new window, Button", which is the closest match to the web. Android has neither. Appt's Compose workaround of appending the hint to the content description made TalkBack read the description and then the button's own text again: "Open report, opens in a new window, open report, button".

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Weak | Weak | Partial | Partial | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 3 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 3. aria-describedby
A button with a description read after its name.
Open report Opens in a new window button
Opens in a new window
end of 3. aria-describedby region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
3. aria-describedby, Heading
Open report (hint), Button, Opens in a new window
Open report (custom content), Note, Opens in a new window, Button
Open report (UlKit, hint), Button, Opens in a new window
Open report (UlKit, hint), Button, , Opens in a new window
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
3. aria-describedby. Heading
Open report, opens in a new window. Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Open report (UIKit, hint), Button, Opens in a new window" for `accessibilityHint`; the custom-content button could not be focused by the driver, so its wording is unverified
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Open report, hint, button, opens in a new window" with `accessibilityHint`, the hint after the role and a pause; "Open report, custom content, note, opens in a new window, button" with `accessibilityCustomContent("Note", ..., importance: .high)`, inline before the role. The words "hint" and "custom content" were part of the buttons' own labels
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "Open report, opens in a new window, button" for a button whose `contentDescription` carries both
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Open report, opens in a new window, open report, button, double tap to activate" for a button with the hint appended to `contentDescription`; the description was spoken, then the child text again
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "Opens in a new window" then "Open report, button" as two elements for a `Button` and a `Text` under `mergeDescendants`; the button kept its own node
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe, with `clearAndSetSemantics`: "Open report, opens in a new window, button" as one element
- **Web:** Safari on macOS with VoiceOver, 25 Sep 2026: "Open report, opens in a new window, button"

---

Sources and index: [Appt accessibility-hint](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-hint), [States and properties](../states-and-properties.md)
