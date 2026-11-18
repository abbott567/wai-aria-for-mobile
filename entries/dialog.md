# `dialog` / `alertdialog`

**On the web:** A dialog, or an alert dialog that needs a response.

A web screen reader said: "Delete this item? web dialogue with 4 items"

**In short:** A dialog. Titles announced everywhere; the word dialog only on the web.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use UIAlertController for alerts.** Use `UIAlertController`; VoiceOver announces the title.

Docs: [UIAlertController](https://developer.apple.com/documentation/uikit/uialertcontroller)

**Custom dialog.** For a custom dialog set `accessibilityViewIsModal = true` and post `.screenChanged` with its heading so VoiceOver announces it.

Docs: [accessibilityViewIsModal](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityviewismodal), [UIAccessibility.Notification.screenChanged](https://developer.apple.com/documentation/uikit/uiaccessibility/notification/screenchanged)

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use a system presentation with a heading.** Use `.alert`, `.confirmationDialog` or `.sheet`, and give a sheet a heading with the `.isHeader` trait so VoiceOver announces "Edit name, heading" on open. Nothing says dialog.

Docs: [alert](https://developer.apple.com/documentation/swiftui/view/alert(_:ispresented:actions:)), [confirmationDialog](https://developer.apple.com/documentation/swiftui/view/confirmationdialog(_:ispresented:titlevisibility:actions:)), [sheet](https://developer.apple.com/documentation/swiftui/view/sheet(ispresented:ondismiss:content:)), [AccessibilityTraits.isHeader](https://developer.apple.com/documentation/swiftui/accessibilitytraits/isheader)

What the user hears with VoiceOver: "Discard changes? for an alert; Edit name, Heading for a sheet"

### Android

#### Android Views

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use AlertDialog or DialogFragment.** Use `AlertDialog` or `DialogFragment`, which keep focus inside. TalkBack lands on and reads the dialog's message when there is one, "This cannot be undone.", and otherwise its first button; a title on its own was not announced, so give the dialog a message that says what it is for.

Docs: [AlertDialog](https://developer.android.com/reference/android/app/AlertDialog), [DialogFragment](https://developer.android.com/reference/androidx/fragment/app/DialogFragment)

#### Jetpack Compose

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use AlertDialog with a title.** Use `AlertDialog` with a title, which TalkBack announces on open. For a plain `Dialog`, put a `Text` with `semantics { heading() }` first inside it; TalkBack then lands on and reads the heading. A `paneTitle` on the content was not announced on open.

Docs: [AlertDialog](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [Dialog](https://developer.android.com/reference/kotlin/androidx/compose/ui/window/package-summary), [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Discard changes?"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use Modal with a heading.** Use `Modal` and give it a heading; `role="dialog"` is accepted but silent on iOS.

Docs: [Modal](https://reactnative.dev/docs/modal), [role](https://reactnative.dev/docs/accessibility#role)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use showDialog with a heading.** Present it with `showDialog` and give it a heading; the dialog roles reach only the web.

Docs: [showDialog](https://api.flutter.dev/flutter/material/showDialog.html)

## Why

The web says "web dialogue with 4 items". iOS's alert announced "Discard changes?" and the custom sheet its heading, "Edit name, Heading"; nothing said dialog or alert. Compose's `AlertDialog` announced its title, but a plain `Dialog` with a pane title announced only its first button. Focus after close is reliable on iOS and not in Compose.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 38 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 38. dialog and alertdialog
Open dialog button
Open alert dialog button
end of 38. dialog and alertdialog region
[activation run on "Open dialog"]
[focused] Open dialog button
[activated] Name edit text
[moved away and back] end of main
[activation run on "Open alert dialog"]
[focused] Open alert dialog button
[activated] Keep button Discard changes? web alert dialogue
[moved away and back] Keep button
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
38. dialog slash alertdialog, Heading
Open dialog, Button
Open alert dialog, Button
Open alert dialog (UlKit), Button
[activation run on "Open dialog"]
[focused] Open dialog, Button
[activated] Edit name, Heading
[moved away and back] Open dialog, Button
[activation run on "Open alert dialog"]
[focused] Open alert dialog, Button
[activated] Discard changes?
[moved away and back] Open alert dialog, Button
[activation run on "Open alert dialog (UIKit)"]
[focused] Open alert dialog (UlKit), Button
[activated] Open alert dialog (UlKit), Button
[moved away and back] Open alert dialog (UlKit), Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
38. dialog / alertdialog. Heading
(hint) Double-tap to activate.
Open dialog. Button
(hint) Double-tap to activate.
Open alert dialog. Button
36. tablist / tab / tabpanel. Heading
Summary
(hint) Double-tap to activate.
OPEN DIALOG (VIEWS). Button
[activation run on "Open dialog"]
[focused] Open dialog. Button. Out of list
[activated] Edit name. Heading
[activation run on "Open alert dialog"]
[focused] Open alert dialog. Button. Out of list
[activated] Discard changes?
[activation run on "Open dialog (Views)"]
[focused] OPEN DIALOG (VIEWS). Button
[activated] (hint) Double-tap to activate.
DONE. Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, by ear with the Caption Panel, rebuilt probe: when the `UIAlertController` appeared "Discard changes?" was read first; swiping on gave "This cannot be undone." and the two actions as "button". The probe's actions were Cancel and Delete at the time; they are now Keep and Discard to match the web
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Open dialog was followed by "Edit name, Heading", the sheet's heading; Open alert dialog by "Discard changes?", the alert title; nothing said dialog or alert
- **Android Views:** Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Dynamic pane" once, when a pane with `setAccessibilityPaneTitle` became visible; nothing when focus moved into it; nothing for a pane present at launch
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: activating Open dialog (Views), an `AlertDialog` with only a title and a button, was followed by "Done, button"; one with a message was followed by the message
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: clicking Open alert dialog was followed by "Discard changes?", the `AlertDialog` title; clicking Open dialog, a plain `Dialog` whose content had `paneTitle = "Edit name"`, was followed only by "Done, button", the pane title unspoken
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: activating Open dialog, a `Dialog` with a heading inside it, was followed by "Edit name, heading"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Open dialog button", "Open alert dialog button"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after Open dialog, "Name edit text", focus moved into the dialog; after Open alert dialog, "Keep button"
- **Web:** Safari on macOS with VoiceOver, 13 Oct 2026, activation over AppleScript, rebuilt page: after Open alert dialog, "Keep button, Discard changes? web alert dialogue"

---

Sources and index: [Appt accessibility-dialog](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-dialog), [Roles](../roles.md)
