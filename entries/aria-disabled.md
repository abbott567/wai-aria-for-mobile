# `aria-disabled`

**On the web:** Marks a control as disabled while leaving it in the reading order.

A web screen reader said: "Submit dimmed button"

**In short:** A disabled control that stays in the reading order. Exact everywhere, with one UIKit question.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Disable the control.** Set `isEnabled = false` on the control and also add the `.notEnabled` trait to its `accessibilityTraits`. On iOS 26 a disabled `UIButton` hosted in SwiftUI was read as "Submit, button" with no "dimmed", while an element carrying the trait was read "Submit, dimmed, button".

Docs: [UIControl.isEnabled](https://developer.apple.com/documentation/uikit/uicontrol/isenabled), [UIAccessibilityTraits.notEnabled](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/notenabled), [accessibilityTraits](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitytraits), [UIButton](https://developer.apple.com/documentation/uikit/uibutton)

**Custom element.** For a custom element that is not a control, add the `.notEnabled` trait.

Docs: [UIAccessibilityTraits.notEnabled](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/notenabled)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Disable the view.** Add `.disabled(true)`. VoiceOver reads "Submit, dimmed, button". This also blocks input; there is no accessibility-only form.

Docs: [disabled](https://developer.apple.com/documentation/swiftui/view/disabled(_:))

What the user hears with VoiceOver: "Submit, dimmed, Button"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Disable the view.** Set `isEnabled = false`. TalkBack reads "Submit, button, disabled" and keeps it focusable.

Docs: [View.setEnabled](https://developer.android.com/reference/android/view/View#setEnabled(boolean))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Disable the control.** Pass `enabled = false` to the control, or add `Modifier.semantics { disabled() }` to a non-control. TalkBack reads "disabled" after the role.

Docs: [Button](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Submit, button, disabled"

### React Native

#### React Native

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set the disabled state.** Add `aria-disabled` (or `accessibilityState={{ disabled: true }}`).

Docs: [aria-disabled](https://reactnative.dev/docs/accessibility#aria-disabled), [accessibilityState](https://reactnative.dev/docs/accessibility#accessibilitystate)

### Flutter

#### Flutter

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set enabled false.** Pass `enabled: false` to `Semantics`.

Docs: [SemanticsProperties.enabled](https://api.flutter.dev/flutter/semantics/SemanticsProperties/enabled.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## Why

The web says "Submit dimmed button", SwiftUI "Submit, dimmed, Button", Android "Submit, button, disabled" for a disabled button and also for a plain text with the disabled semantic. The UIKit button wrapped in SwiftUI was read without "dimmed", which may be the wrapper dropping the trait; it is flagged in the entry rather than counted against UIKit.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## Screen reader output

Verbatim from the saved runs, section 9 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 9. aria-disabled
A button that is disabled but still focusable.
Submit dimmed button
end of 9. aria-disabled region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
9. aria-disabled, Heading.
Submit, dimmed, Button
Submit (UlKit), Button
Submit (Ulkit, custom), dimmed, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
9. aria-disabled. Heading
Submit. Button. disabled
SUBMIT (VIEWS). Button. disabled
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Submit, Button" for a `UIButton` with `isEnabled = false` inside a SwiftUI wrapper, with no "dimmed"; whether the wrapper dropped the trait is untested
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Submit (UIKit), Button" for a `UIButton` with `isEnabled = false`, no "dimmed"; "Submit (UIKit, custom), dimmed, Button" for a label with the `.notEnabled` trait
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Submit, dimmed, Button" for `.disabled(true)`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Submit (Views), button, disabled"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Submit, button, disabled" for `enabled = false`; "Submit (semantics disabled), disabled" for a text with `semantics { disabled() }`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Submit dimmed button"

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
