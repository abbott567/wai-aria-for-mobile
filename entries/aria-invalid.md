# `aria-invalid` + `aria-errormessage`

An invalid field with an error. Native on Android, by value on iOS, missing in React Native.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Exact | Exact | Weak | Weak | **Weak** |

## What the tests show

The web says "invalid data email field" and reads the linked message as the next item. Android is first class: Compose read "Error: Enter an email address in the correct format, craig@, edit box, Email" with the error first. iOS has no invalid state, so the error written into the value gave "craig at, invalid, enter an email address in the correct format, Text field", which is complete if hand-made. React Native has no error prop in current docs or types.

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
No API; error in the value, announced on appearance
craig at, invalid, enter an email address in the correct format, Text field, Double-tap to edit.
Enter an email address in the correct format
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
12. aria-invalid + aria-errormessage. Heading
Compose: TextField isError + semantics { error() }. Views: setError + setContentInvalid
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
Error: Enter an email address in the correct format. craig@. Edit box. Email
```

## UIKit

**Rating: Weak.** Put the error in `accessibilityValue` or the label and post an announcement when it appears.

API: none; put the error in the label, value or hint (workaround)

## SwiftUI

**Rating: Weak.** Same as UIKit: `.accessibilityValue` carrying the error, plus an announcement on appearance.

API: none; show a `Text` and post an announcement of the error (workaround)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "craig at, invalid, enter an email address in the correct format, Text field, Double-tap to edit." with the error written into `accessibilityValue`

## Android Views

**Rating: Exact.** Use `setError()` on the field and `setContentInvalid(true)` on the node; `TextInputLayout.error` does both.

API: `setError()` (API 21) + `setContentInvalid(true)` (API 19) on the node; `TextInputLayout.error` (state)

## Jetpack Compose

**Rating: Exact.** Use `TextField(isError = true)` with `semantics { error("...") }`. Check the import, since Kotlin's own `error()` throws.

API: `semantics { error("...") }` + `TextField(isError = true)` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Error: Enter an email address in the correct format, craig@, edit box, Email" for `TextField(isError = true)` with `semantics { error() }`; the error is spoken first

## React Native

**Rating: Weak.** Put the error in `accessibilityLabel` or `accessibilityValue` and announce it with `AccessibilityInfo.announceForAccessibility`.

API: none; no error-message prop exists in the current docs or types (workaround)

## Flutter

**Rating: Weak.** Put the error in the label or value and announce it. `validationResult` exists but neither mobile bridge reads it.

API: `validationResult: SemanticsValidationResult.invalid` exists but neither mobile bridge reads it; put the error in the label or announce it (workaround)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "craig@ Insertion at beginning of text. Email invalid data email field", then "Enter an email address in the correct format" as the next item

---

Sources and index: [Appt input-errors](https://github.com/appt-org/accessibility-code-examples/tree/main/input-errors), [States and properties](../states-and-properties.md)
