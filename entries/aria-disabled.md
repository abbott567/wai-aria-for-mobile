# `aria-disabled`

**On the web:** Marks a control as disabled while leaving it in the reading order.

A web screen reader said: "Submit dimmed button"

**In short:** A disabled control that stays in the reading order. Exact everywhere, with one UIKit question.

## What to ask for

### iOS

- **UIKit: Yes, and it sounds the same.** Set `isEnabled = false` on controls, or add the `.notEnabled` trait to a custom element. API: `.notEnabled` trait; `isEnabled = false` on controls.
- **SwiftUI: Yes, and it sounds the same.** Use `.disabled(true)`; it both blocks input and marks the element dimmed. There is no accessibility-only trait. API: `.disabled(true)`, which also blocks input; SwiftUI's trait set has no not-enabled trait.

What the user hears with VoiceOver: "Submit, dimmed, Button"

### Android

- **Android Views: Yes, and it sounds the same.** Set `isEnabled = false`. API: `isEnabled = false`.
- **Jetpack Compose: Yes, and it sounds the same.** Pass `enabled = false` to controls, or `semantics { disabled() }` on anything else. API: `semantics { disabled() }`.

What the user hears with TalkBack: "Submit, button, disabled"

### React Native

- **React Native: Yes, and it sounds the same.** Use `aria-disabled` or `accessibilityState={{ disabled }}`. API: `aria-disabled` / `accessibilityState={{ disabled }}`.

### Flutter

- **Flutter: Yes, and it sounds the same.** Set `enabled: false` on `Semantics`. API: `Semantics(enabled: false)`; iOS `.notEnabled`, Android `setEnabled(false)`.

## Why

The web says "Submit dimmed button", SwiftUI "Submit, dimmed, Button", Android "Submit, button, disabled" for a disabled button and also for a plain text with the disabled semantic. The UIKit button wrapped in SwiftUI was read without "dimmed", which may be the wrapper dropping the trait; it is flagged in the entry rather than counted against UIKit.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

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
disabled(true)
Submit, dimmed, Button
Ulkit: is Enabled equals false
Submit, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
9. aria-disabled. Heading
Compose: enabled = false / semantics { disabled() }. Views: isEnabled = false
Submit. Button. disabled
Submit (semantics disabled). disabled
SUBMIT (VIEWS). Button. disabled
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Submit, Button" for a `UIButton` with `isEnabled = false` inside a SwiftUI wrapper, with no "dimmed"; whether the wrapper dropped the trait is untested
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Submit, dimmed, Button" for `.disabled(true)`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Submit (Views), button, disabled"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Submit, button, disabled" for `enabled = false`; "Submit (semantics disabled), disabled" for a text with `semantics { disabled() }`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Submit dimmed button"

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
