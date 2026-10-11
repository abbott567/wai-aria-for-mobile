# `dialog` / `alertdialog`

A dialog. Titles announced everywhere; the word dialog only on the web.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | Weak | **Weak** |

## What the tests show

The web says "web dialogue with 4 items". iOS's alert announced "Discard changes?" and the custom sheet its heading, "Edit name, Heading"; nothing said dialog or alert. Compose's `AlertDialog` announced its title, but a plain `Dialog` with a pane title announced only its first button. Focus after close is reliable on iOS and not in Compose.

## Screen reader output

Verbatim from the saved runs, section 38 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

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
[activated] Keep button
[moved away and back] end of main
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
alertdialog, Heading 38. dialog slash
Open dialog, Button
Open alert dialog, Button
[activation run on "Open dialog"]
[focused] Open dialog, Button
[activated] Edit name, Heading
[activation run on "Open alert dialog"]
[focused] Open alert dialog, Button
[activated] Discard changes?
[moved away and back] Open alert dialog, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
38. dialog / alertdialog. Heading
Compose: AlertDialog; custom Dialog with paneTitle
(hint) Double-tap to activate.
Open dialog. Button
(hint) Double-tap to activate.
Open alert dialog. Button
[activation run on "Open dialog"]
[focused] Open dialog. Button. Out of list
[activated] (hint) Double-tap to activate.
Done. Button
[activation run on "Open alert dialog"]
[focused] Open alert dialog. Button. Out of list
[activated] Discard changes?
```

## UIKit

**Rating: Partial.** Use `UIAlertController` for alerts; for a custom dialog set `accessibilityViewIsModal` and post `.screenChanged` to its heading.

API: `UIAlertController` announces "alert"; custom views use `accessibilityViewIsModal` + `.screenChanged` notification (state)

## SwiftUI

**Rating: Partial.** Use `.alert`, `.confirmationDialog` or `.sheet`, and give a custom sheet a heading so VoiceOver has something to announce.

API: `.alert()` / `.confirmationDialog()` / `.sheet()`; `.isModal` trait on a custom view (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Open dialog was followed by "Edit name, Heading", the sheet's heading; Open alert dialog by "Discard changes?", the alert title; nothing said dialog or alert

## Android Views

**Rating: Partial.** Use `AlertDialog` or `DialogFragment`; set a pane title on a custom one.

API: `AlertDialog` / `DialogFragment`, which set `className = AlertDialog`; `setPaneTitle()` (API 28, a compat extra before) on custom; TalkBack speaks the title once when the pane appears, never when focus enters it, and at launch the activity title wins over it (device test 25 Sep 2026) (state)

Notes from listening:

- Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Dynamic pane" once, when a pane with `setAccessibilityPaneTitle` became visible; nothing when focus moved into it; nothing for a pane present at launch

## Jetpack Compose

**Rating: Partial.** Use `AlertDialog` with a title. A plain `Dialog` needs a heading inside it; `paneTitle` was not announced on open.

API: `AlertDialog` / `Dialog`; `Modifier.semantics { paneTitle = "..." }` for custom (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: clicking Open alert dialog was followed by "Discard changes?", the `AlertDialog` title; clicking Open dialog, a plain `Dialog` whose content had `paneTitle = "Edit name"`, was followed only by "Done, button", the pane title unspoken

## React Native

**Rating: Partial.** Use `Modal`, with `role="dialog"` accepted but silent on iOS; give it a heading.

API: `role="dialog"` / `"alertdialog"`, no iOS trait; `accessibilityRole` has only `"alert"`, spoken as value text on iOS; `Modal` component, `accessibilityViewIsModal` on iOS (state / value)

## Flutter

**Rating: Weak.** Use `showDialog` and give the dialog a heading; the dialog roles reach only the web.

API: `SemanticsRole.dialog` / `.alertDialog` exist; neither mobile bridge reads them; `showDialog` sets `scopesRoute` + `namesRoute`, which announce the route name (workaround)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Open dialog button", "Open alert dialog button"
- Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after Open dialog, "Name edit text", focus moved into the dialog; after Open alert dialog, "Keep button"

---

Sources and index: [Appt accessibility-dialog](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-dialog), [Roles](../roles.md)
