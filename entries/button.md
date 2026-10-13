# `button`

**On the web:** A control that performs an action when activated.

A web screen reader said: "Save button"

**In short:** A button. Exact everywhere.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use UIButton or the button trait.** Use a `UIButton`, or add the `.button` trait to a custom tappable view. VoiceOver reads "Save, button".

Docs: [UIButton](https://developer.apple.com/documentation/uikit/uibutton), [UIAccessibilityTraits.button](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/button)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use Button or the button trait.** Use `Button`, or add `.accessibilityAddTraits(.isButton)` to a custom tappable view.

Docs: [Button](https://developer.apple.com/documentation/swiftui/button), [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isButton](https://developer.apple.com/documentation/swiftui/accessibilitytraits/isbutton)

What the user hears with VoiceOver: "Save, Button"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use Button or the Button class name.** Use a `Button` widget, or set the node's class name to `android.widget.Button` on a custom clickable view. TalkBack reads "Save, button".

Docs: [Button](https://developer.android.com/reference/android/widget/Button)

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use Button or the button role.** Use `Button`, or `Modifier.clickable(role = Role.Button)` on a custom composable.

Docs: [Button](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [clickable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/package-summary), [role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)

What the user hears with TalkBack: "Save, button"

### React Native

#### React Native

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Button role.** Set `role="button"` (or `accessibilityRole="button"`) on a `Pressable`.

Docs: [role](https://reactnative.dev/docs/accessibility#role), [accessibilityRole](https://reactnative.dev/docs/accessibility#accessibilityrole), [Pressable](https://reactnative.dev/docs/pressable)

### Flutter

#### Flutter

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set button.** Pass `button: true` to `Semantics`.

Docs: [SemanticsProperties.button](https://api.flutter.dev/flutter/semantics/SemanticsProperties/button.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## Why

Every platform said the name and "button" and nothing else. Compose's clickable box with the button role sounded the same as a real `Button`.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## Screen reader output

Verbatim from the saved runs, section 22 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 22. button
Save button
end of 22. button region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
22. button, Heading
Save, Button
Save (UlKit), Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
(hint) Double-tap to activate.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
App Tester
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Save (UIKit), Button"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Save, Button"
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "Save (Views), button"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Save, button" for `Button`, and the same for a `Box` with `clickable(role = Role.Button)`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Save button"

---

Sources and index: [Appt accessibility-role](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-role), [Roles](../roles.md)
