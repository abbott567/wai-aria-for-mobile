# `aria-modal`

**On the web:** Keeps the screen reader inside a dialog so the page behind it cannot be reached.

A web screen reader said: "Delete this item? web dialogue with 4 items"

**In short:** Keeping the screen reader inside a dialog. Exact on iOS, by component on Android.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Mark the overlay modal and move focus.** On a custom overlay set `accessibilityViewIsModal = true` so VoiceOver ignores everything behind it, and post `UIAccessibility.post(notification: .screenChanged, argument: firstElement)` so focus lands inside. System alerts and sheets do this already.

Docs: [accessibilityViewIsModal](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityviewismodal), [UIAccessibility.post](https://developer.apple.com/documentation/uikit/uiaccessibility/post(notification:argument:)), [UIAccessibility.Notification.screenChanged](https://developer.apple.com/documentation/uikit/uiaccessibility/notification/screenchanged)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use a system presentation.** Present the dialog with `.sheet`, `.alert` or `.confirmationDialog`, which are modal already, and give it a heading so VoiceOver announces something on open.

Docs: [sheet](https://developer.apple.com/documentation/swiftui/view/sheet(ispresented:ondismiss:content:)), [alert](https://developer.apple.com/documentation/swiftui/view/alert(_:ispresented:actions:)), [confirmationDialog](https://developer.apple.com/documentation/swiftui/view/confirmationdialog(_:ispresented:titlevisibility:actions:))

**Custom overlay.** For a custom overlay, add `.accessibilityAddTraits(.isModal)` to its root so VoiceOver ignores sibling content.

Docs: [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isModal](https://developer.apple.com/documentation/swiftui/accessibilitytraits/ismodal)

What the user hears with VoiceOver: "Delete this item?, Heading"

### Android

#### Android Views

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use a Dialog.** Present it as a `Dialog` or `AlertDialog`, which TalkBack keeps focus inside.

Docs: [Dialog](https://developer.android.com/reference/android/app/Dialog), [AlertDialog](https://developer.android.com/reference/android/app/AlertDialog)

**Custom overlay.** For a custom overlay, set `importantForAccessibility = noHideDescendants` on every view behind it while it is open, and restore afterwards.

Docs: [View.setImportantForAccessibility](https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int))

#### Jetpack Compose

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use a Dialog.** Present it with `Dialog` or `AlertDialog`; TalkBack traps focus inside and announces the title. A custom overlay has to hide the content behind it itself; `paneTitle` names a pane but does not trap focus.

Docs: [Dialog](https://developer.android.com/reference/kotlin/androidx/compose/ui/window/package-summary), [AlertDialog](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [paneTitle](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Delete this item?"

### React Native

#### React Native

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use Modal.** Use the `Modal` component. `accessibilityViewIsModal` reaches iOS only.

Docs: [Modal](https://reactnative.dev/docs/modal), [accessibilityViewIsModal](https://reactnative.dev/docs/accessibility#accessibilityviewismodal-ios)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use showDialog.** Present it with `showDialog`, which marks the route and blocks what is behind. For a custom overlay wrap the page in `BlockSemantics`.

Docs: [showDialog](https://api.flutter.dev/flutter/material/showDialog.html), [BlockSemantics](https://api.flutter.dev/flutter/widgets/BlockSemantics-class.html)

## Why

The web dialog announced "Delete this item? web dialogue with 4 items". The SwiftUI sheet announced its heading, "Delete this item?, Heading", and Compose's `AlertDialog` its title. iOS has a real modal trait for custom overlays; Android relies on the dialog components, and a custom overlay has to hide what is behind it. Where focus lands after the dialog closes also differs: iOS can place it, Compose cannot reliably.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Weak | Weak | Weak | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 14 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 14. aria-modal
A button that opens a modal dialog.
Delete item button
end of 14. aria-modal region
[activation run on "Delete item"]
[focused] Delete item button
[activated] Delete this item? web dialogue with 4 items Cancel button
[moved away and back] Cancel button
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
14. aria-modal, Heading.
Delete item, Button
Delete item (UlKit), Button
[activation run on "Delete item"]
[focused] Delete item, Button
[activated] Delete this item?, Heading
[moved away and back] Delete item, Button
[activation run on "Delete item (UIKit)"]
[focused] Delete item (UlKit), Button
[activated] Delete item (UlKit), Button
[moved away and back] Delete item (UlKit), Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
14. aria-modal. Heading
(hint) Double-tap to activate.
Delete item. Button
(hint) Double-tap to activate.
DELETE ITEM (VIEWS). Button
[activation run on "Delete item"]
[focused] Delete item. Button
[activated] Delete this item?
[activation run on "Delete item (Views)"]
[focused] DELETE ITEM (VIEWS). Button
[activated] This cannot be undone.
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, by ear with the Caption Panel, rebuilt probe: when the `UIAlertController` appeared "Delete this item?" was read first; swiping on gave "This cannot be undone.", "Cancel, button", "Delete, button"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating Delete item was followed by "Delete this item?, Heading", focus landing on the sheet's heading
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: activating Delete item was followed by "Delete this item?, Heading"
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: activating Delete item (Views) was followed by "This cannot be undone.", the `AlertDialog` message, with focus inside the dialog
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: clicking Delete item was followed by "Delete this item?", the `AlertDialog` title, with focus moved into the dialog
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Delete item button"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: after activating Delete item, "Delete this item? web dialogue with 4 items Cancel button"

---

Sources and index: [Appt accessibility-modal](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-modal), [States and properties](../states-and-properties.md)
