# `heading`

**On the web:** A heading, used to navigate the page by structure.

A web screen reader said: "heading level 3 Your basket"

**In short:** A heading. Exact everywhere, without levels.

## What to ask for

### iOS

- **UIKit: Yes, and it sounds the same.** Add the `.header` trait. API: `.header` trait.
- **SwiftUI: Yes, and it sounds the same.** Add `.accessibilityAddTraits(.isHeader)`. API: `.accessibilityHeading(.h1)` or `.accessibilityAddTraits(.isHeader)`.

What the user hears with VoiceOver: "Your basket, Heading"

### Android

- **Android Views: Yes, and it sounds the same.** Call `ViewCompat.setAccessibilityHeading(view, true)`. API: `setAccessibilityHeading(true)`.
- **Jetpack Compose: Yes, and it sounds the same.** Use `semantics { heading() }`. API: `semantics { heading() }`.

What the user hears with TalkBack: "Your basket, heading"

### React Native

- **React Native: Yes, and it sounds the same.** Use `role="heading"` or `accessibilityRole="header"`. API: `role="heading"` / `accessibilityRole="header"`.

### Flutter

- **Flutter: Yes, and it sounds the same.** Set `header: true`. API: `Semantics(header: true)` or `headingLevel:`; iOS `.header`, Android `setHeading()`.

## Why

The web says "heading level 3 Your basket". Every platform said "heading" and no level. See the heading level entry for the SwiftUI level modifier, which on its own did not make a heading.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## Screen reader output

Verbatim from the saved runs, section 32 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 32. heading
heading level 3 Your basket
end of 32. heading region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
32. heading, Heading.
Your basket, Heading.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
32. heading. Heading
Your basket. Heading
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Your basket, Heading."
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Your basket, heading"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "heading level 3 Your basket"

---

Sources and index: [Appt screen-headers](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-headers), [Roles](../roles.md)
