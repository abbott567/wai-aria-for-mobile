# `tooltip`

**On the web:** Extra text shown on hover or focus and read as the control's description.

A web screen reader said: "Info Prices include VAT button"

**In short:** A tooltip. The hint on iOS, the tooltip text on Android Views, nothing elsewhere.

## What to ask for

### iOS

- **UIKit: Only by a workaround.** Put the text in `accessibilityHint`. API: none; `UIToolTipInteraction` (iOS 15+, iPadOS pointer only); use `accessibilityHint`.
- **SwiftUI: Only by a workaround.** Use `.accessibilityHint()`. API: `.help()`, macOS only; use `.accessibilityHint()`.

What the user hears with VoiceOver: "Info, Button, Prices include VAT"

### Android

- **Android Views: Yes, with a difference.** Set `tooltipText`; TalkBack reads it after the role. API: `tooltipText` (API 26); TalkBack 17 speaks it after the role on focus and offers a long-press hint.
- **Jetpack Compose: Only by a workaround.** Put the text in the trigger's content description; `TooltipBox` itself is silent. API: `TooltipBox` / `PlainTooltip`; no semantics role.

What the user hears with TalkBack: "Info, button, Prices include VAT (Views)"

### React Native

- **React Native: Only by a workaround.** Put the text in `accessibilityHint`. API: `role="tooltip"` accepted, no iOS trait; `accessibilityHint`.

### Flutter

- **Flutter: Yes, with a difference.** Set `tooltip:`; it is appended to the iOS label and becomes Android's tooltip text. API: `Semantics(tooltip:)`, which the `Tooltip` widget sets; appended to the iOS label, `setTooltipText()` on Android (API 28+).

## Why

The web says "Info Prices include VAT button" with the tooltip as a separate item too. iOS read the hint, "Info, Button, Prices include VAT". Android Views' tooltip text was spoken after the role with a long-press hint, which is better than the entry expected. Compose's tooltip box has no semantics role.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Partial | Weak | Weak | Partial | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 40 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 40. tooltip
Info Prices include VAT button
Prices include VAT
end of 40. tooltip region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
40. tooltip, Heading
No tooltip; the text goes in the hint
Info, Button, Prices include VAT
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
40. tooltip. Heading
Compose: TooltipBox. Views: tooltipText
(hint) Double-tap and hold to show tooltip.
(hint) Double-tap to activate.
INFO (VIEWS). Button. Prices include VAT
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Info, Button, Prices include VAT" for a hint
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Info (Views), button, Prices include VAT" with the hint "Double-tap and hold to show tooltip" for `tooltipText`; the tooltip text is spoken after the role
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Info Prices include VAT button", then "Prices include VAT" as its own item

---

Sources and index: [Roles](../roles.md)
