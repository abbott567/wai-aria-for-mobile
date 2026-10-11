# `aria-disabled`

A disabled control that stays in the reading order. Exact everywhere, with one UIKit question.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## What the tests show

The web says "Submit dimmed button", SwiftUI "Submit, dimmed, Button", Android "Submit, button, disabled" for a disabled button and also for a plain text with the disabled semantic. The UIKit button wrapped in SwiftUI was read without "dimmed", which may be the wrapper dropping the trait; it is flagged in the entry rather than counted against UIKit.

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

## UIKit

**Rating: Exact.** Set `isEnabled = false` on controls, or add the `.notEnabled` trait to a custom element.

API: `.notEnabled` trait; `isEnabled = false` on controls (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Submit, Button" for a `UIButton` with `isEnabled = false` inside a SwiftUI wrapper, with no "dimmed"; whether the wrapper dropped the trait is untested

## SwiftUI

**Rating: Exact.** Use `.disabled(true)`; it both blocks input and marks the element dimmed. There is no accessibility-only trait.

API: `.disabled(true)`, which also blocks input; SwiftUI's trait set has no not-enabled trait (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Submit, dimmed, Button" for `.disabled(true)`

## Android Views

**Rating: Exact.** Set `isEnabled = false`.

API: `isEnabled = false` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Submit (Views), button, disabled"

## Jetpack Compose

**Rating: Exact.** Pass `enabled = false` to controls, or `semantics { disabled() }` on anything else.

API: `semantics { disabled() }` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Submit, button, disabled" for `enabled = false`; "Submit (semantics disabled), disabled" for a text with `semantics { disabled() }`

## React Native

**Rating: Exact.** Use `aria-disabled` or `accessibilityState={{ disabled }}`.

API: `aria-disabled` / `accessibilityState={{ disabled }}` (state)

## Flutter

**Rating: Exact.** Set `enabled: false` on `Semantics`.

API: `Semantics(enabled: false)`; iOS `.notEnabled`, Android `setEnabled(false)` (state)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Submit dimmed button"

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
