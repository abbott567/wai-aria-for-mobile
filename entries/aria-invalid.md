# `aria-invalid` + `aria-errormessage`

**On the web:** Marks a field as invalid and, with aria-errormessage, links the error text to it.

A web screen reader said: "Email invalid data email field, then the message"

**In short:** An invalid field with an error. Native on Android, by value on iOS, missing in React Native.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Put the error in the value and announce it.** Set the field's `accessibilityValue` to the entered text followed by "invalid" and the message, for example "craig@, invalid, enter an email address in the correct format", and post an announcement of the message when it appears. VoiceOver reads the value before "text field".

Docs: [accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue)

#### SwiftUI

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Put the error in the value and announce it.** Add `.accessibilityValue("\(text), invalid, \(message)")` to the field while it is invalid, and post `AccessibilityNotification.Announcement(message).post()` when the error appears.

Docs: [accessibilityValue](https://developer.apple.com/documentation/swiftui/view/accessibilityvalue(_:)), [AccessibilityNotification.Announcement](https://developer.apple.com/documentation/accessibility/accessibilitynotification/announcement)

What the user hears with VoiceOver: "craig at, invalid, enter an email address in the correct format, Text field"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set the error on the field.** Call `setError(message)` on the `EditText`, or set `error` on a `TextInputLayout`, and set `isContentInvalid = true` on the node through a delegate. TalkBack reads the error with the field.

Docs: [AccessibilityNodeInfoCompat.setError](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setError(java.lang.CharSequence)), [EditText](https://developer.android.com/reference/android/widget/EditText), [TextInputLayout](https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout), [AccessibilityNodeInfoCompat.setContentInvalid](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setContentInvalid(boolean))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Mark the field as an error.** Pass `isError = true` to the `TextField` and add `Modifier.semantics { error(message) }`. TalkBack reads "Error: enter an email address in the correct format, craig@, edit box". Import `androidx.compose.ui.semantics.error`, not Kotlin's `error()`, which throws. The error is read when the field is focused; it is not announced at the moment it appears, so if that matters also show the message in a polite live region or announce it.

Docs: [TextField](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Error: Enter an email address in the correct format, craig@, edit box"

### React Native

#### React Native

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Put the error in the label and announce it.** Include the message in the field's `accessibilityLabel` or `accessibilityValue` while invalid, and call `AccessibilityInfo.announceForAccessibility(message)` when it appears. React Native has no error prop.

Docs: [accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel), [accessibilityValue](https://reactnative.dev/docs/accessibility#accessibilityvalue), [AccessibilityInfo.announceForAccessibility](https://reactnative.dev/docs/accessibilityinfo#announceforaccessibility)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Put the error in the label and announce it.** Include the message in the field's `label:` or `value:` while invalid and announce it with `SemanticsService.sendAnnouncement`. The `validationResult` property is ignored by both mobile bridges.

Docs: [SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html), [SemanticsProperties.value](https://api.flutter.dev/flutter/semantics/SemanticsProperties/value.html), [SemanticsService.sendAnnouncement](https://api.flutter.dev/flutter/semantics/SemanticsService/sendAnnouncement.html), [SemanticsProperties.validationResult](https://api.flutter.dev/flutter/semantics/SemanticsProperties/validationResult.html)

## Why

The web says "invalid data email field" and reads the linked message as the next item. Android is first class: Compose read "Error: Enter an email address in the correct format, craig@, edit box, Email" with the error first. iOS has no invalid state, so the error written into the value gave "craig at, invalid, enter an email address in the correct format, Text field", which is complete if hand-made. React Native has no error prop in current docs or types.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Exact | Exact | Weak | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 12 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 12. aria-invalid and aria-errormessage
An email field that is invalid, with its error message linked.
Email
craig@ Insertion at beginning of text. Email invalid data email field
Enter an email address in the correct format
end of 12. aria-invalid and aria-errormessage region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
12. aria-invalid plus aria-errormessage, Heading
craig at, Text field, Double-tap to edit.
Validate, Button
Email (UlKit), craig@, invalid, enter an email address in the correct format, Text field, Double-tap to edit.
[activation run on "Validate"]
[focused] Validate, Button
[activated] A11y probe, Heading.
[moved away and back] A11y probe, Heading
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
12. aria-invalid + aria-errormessage. Heading
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
craig@. Edit box. Email
(hint) Double-tap to activate.
Validate. Button
[activation run on "Validate"]
[focused] Validate. Button
[moved away] (hint) Double-tap to activate.
selected. INBOX (VIEWS). Button
[back] (hint) Double-tap to activate.
Validate. Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Email (UIKit), craig@, invalid, enter an email address in the correct format, Text field" with the error in `accessibilityValue`
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "craig at, invalid, enter an email address in the correct format, Text field, Double-tap to edit." with the error written into `accessibilityValue`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Error: Enter an email address in the correct format, craig@, edit box, Email" for `TextField(isError = true)` with `semantics { error() }`; the error is spoken first
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "craig@, edit box, Email" before validation; activating Validate announced nothing; on focus afterwards "Error: Enter an email address in the correct format, craig@, edit box"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "craig@ Insertion at beginning of text. Email invalid data email field", then "Enter an email address in the correct format" as the next item

---

Sources and index: [Appt input-errors](https://github.com/appt-org/accessibility-code-examples/tree/main/input-errors), [States and properties](../states-and-properties.md)
