# `button`

**On the web:** A control that performs an action when activated.

A web screen reader said: "Save button"

**In short:** A button. Exact everywhere.

## What to ask for

### iOS

- **UIKit: Yes, and it sounds the same.** Use `UIButton`, or the `.button` trait on a custom view. API: `.button` trait; `UIButton` sets it.
- **SwiftUI: Yes, and it sounds the same.** Use `Button`, or `.accessibilityAddTraits(.isButton)` on a custom tappable view. API: `Button`; `.accessibilityAddTraits(.isButton)` on anything else.

What the user hears with VoiceOver: "Save, Button"

### Android

- **Android Views: Yes, and it sounds the same.** Use `Button`, or set the node's class name to `Button`. API: `className = Button::class.java.name` on the node; `Button` widget sets it.
- **Jetpack Compose: Yes, and it sounds the same.** Use `Button`, or `Modifier.clickable(role = Role.Button)`. API: `Modifier.clickable(role = Role.Button)` or `semantics { role = Role.Button }`.

What the user hears with TalkBack: "Save, button"

### React Native

- **React Native: Yes, and it sounds the same.** Use `role="button"` or `accessibilityRole="button"`. API: `role="button"` / `accessibilityRole="button"`.

### Flutter

- **Flutter: Yes, and it sounds the same.** Set `button: true` on `Semantics`. API: `Semantics(button: true)`; iOS `.button`, Android `Button` class.

## Why

Every platform said the name and "button" and nothing else. Compose's clickable box with the button role sounded the same as a real `Button`.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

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
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
(hint) Double-tap to activate.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
App Tester
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Save, Button"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Save, button" for `Button`, and the same for a `Box` with `clickable(role = Role.Button)`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Save button"

---

Sources and index: [Appt accessibility-role](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-role), [Roles](../roles.md)
