# `aria-level` (with `role="heading"`)

**On the web:** The level of a heading, so headings read as a hierarchy.

A web screen reader said: "heading level 2 Delivery"

**In short:** Heading levels. Headings everywhere, levels nowhere audible.

## What to ask for

### iOS

- **UIKit: Yes, with a difference.** Add the `.header` trait. There is no level. API: `.header` trait, no level.
- **SwiftUI: Yes, with a difference.** Add `.accessibilityAddTraits(.isHeader)`; add `.accessibilityHeading(.h2)` as well if rotor levels matter, but not instead. API: `.accessibilityHeading(.h1)` sets a level for the rotor but on iOS 26 did not make VoiceOver say heading; add the `.isHeader` trait as well, and no level is spoken.

What the user hears with VoiceOver: "Returns, Heading, with no level"

### Android

- **Android Views: Yes, with a difference.** Call `ViewCompat.setAccessibilityHeading(view, true)`. API: `setAccessibilityHeading(true)` (API 28, a compat extra before), no level.
- **Jetpack Compose: Yes, with a difference.** Use `semantics { heading() }` on the text, not `clearAndSetSemantics`, which drops the text. API: `semantics { heading() }`, no level.

What the user hears with TalkBack: "Delivery, heading, with no level"

### React Native

- **React Native: Yes, with a difference.** Use `role="heading"` or `accessibilityRole="header"`. API: `accessibilityRole="header"`, no level.

### Flutter

- **Flutter: Yes, with a difference.** Set `header: true` or `headingLevel:`; both become a plain heading on mobile. API: `Semantics(headingLevel:)`; iOS `.header` trait, Android `setHeading()` (API 28+); the level itself reaches only the web.

## Why

The web says "heading level 2 Delivery". Every platform marks a heading, but no mobile screen reader speaks a level. SwiftUI's level modifier feeds the rotor only; on iOS 26 it did not even make VoiceOver say heading on its own, where the header trait did. Android has no levels at all.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | Partial | **Partial** |

## Screen reader output

Verbatim from the saved runs, section 17 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 17. aria-level
A heading at level 2 made from a div.
heading level 2 Delivery
end of 17. aria-level region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
17. aria-level, Heading.
accessibility Heading(.h2).,. then the plain is Header trait
A11y probe, Heading.
Delivery
Returns, Heading.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
17. aria-level. Heading
Compose: heading(), no level. Views: setAccessibilityHeading
Delivery. Heading
Returns (Views heading). Heading
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery" with no heading word at all for `.accessibilityHeading(.h2)` on its own; "Returns, Heading." for `.isHeader`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Returns (Views heading), heading"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Delivery, heading"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "heading level 2 Delivery"

---

Sources and index: [Appt screen-headers](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-headers), [States and properties](../states-and-properties.md)
