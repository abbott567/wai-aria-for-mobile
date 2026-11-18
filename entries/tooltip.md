# `tooltip`

**On the web:** Extra text shown on hover or focus and read as the control's description.

A web screen reader said: "Info Prices include VAT button"

**In short:** A tooltip. The hint on iOS, the tooltip text on Android Views, nothing elsewhere.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Put the text in the hint.** Set `accessibilityHint` to the tooltip text. VoiceOver reads "Info, button, Prices include VAT" on focus. The hint is spoken on focus only; double tapping the button says nothing more, so if the text matters after activation, show it on screen as well.

Docs: [accessibilityHint](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityhint)

#### SwiftUI

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Put the text in the hint.** Add `.accessibilityHint("Prices include VAT")`.

Docs: [accessibilityHint](https://developer.apple.com/documentation/swiftui/view/accessibilityhint(_:))

What the user hears with VoiceOver: "Info, Button, Prices include VAT"

### Android

#### Android Views

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Set tooltipText.** Set `tooltipText` (`View.setTooltipText`) on the view. TalkBack reads it after the role, "Info, button, Prices include VAT", and offers a long-press hint.

Docs: [View.setTooltipText](https://developer.android.com/reference/android/view/View#setTooltipText(java.lang.CharSequence))

#### Jetpack Compose

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Put the text in the content description.** Add the tooltip text to the trigger's `contentDescription`; `TooltipBox` has no semantics of its own.

Docs: [contentDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [TooltipBox](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

What the user hears with TalkBack: "Info, button, Prices include VAT (Views)"

### React Native

#### React Native

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Put the text in the hint.** Add `accessibilityHint` with the text.

Docs: [accessibilityHint](https://reactnative.dev/docs/accessibility#accessibilityhint)

### Flutter

#### Flutter

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Set tooltip.** Pass `tooltip:` to `Semantics`; it is appended to the iOS label and becomes Android's tooltip text.

Docs: [SemanticsProperties.tooltip](https://api.flutter.dev/flutter/semantics/SemanticsProperties/tooltip.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## Why

The web says "Info Prices include VAT button" with the tooltip as a separate item too. iOS read the hint, "Info, Button, Prices include VAT". Android Views' tooltip text was spoken after the role with a long-press hint, which is better than the entry expected. Compose's tooltip box has no semantics role.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Partial | Weak | Weak | Partial | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 40 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 40. tooltip
Info Prices include VAT button
Prices include VAT
end of 40. tooltip region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
40. tooltip, Heading
Info, Button, Prices include VAT
Info (UlKit), Button, Prices include VAT
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
40. tooltip. Heading
(hint) Double-tap and hold to show tooltip.
(hint) Double-tap to activate.
INFO (VIEWS). Button. Prices include VAT
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Info (UIKit), Button, Prices include VAT"
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, by ear with the Caption Panel, rebuilt probe: after a double tap on Info (UIKit) the button label was re-read and nothing else; the hint plays on focus only. The probe now also reveals the text on tap
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Info, Button, Prices include VAT" for a hint
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Info (Views), button, Prices include VAT" with the hint "Double-tap and hold to show tooltip" for `tooltipText`; the tooltip text is spoken after the role
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Info Prices include VAT button", then "Prices include VAT" as its own item

---

Sources and index: [Roles](../roles.md)
