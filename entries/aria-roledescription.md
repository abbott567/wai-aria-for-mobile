# `aria-roledescription`

A custom role word. Android Views only.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| None | None | Exact | None | None | None | **None** |

## What the tests show

The web says "Welcome slide". Android Views' role description was spoken as a real role, "Welcome to the tour, Slide". Nothing else has one: the other platforms' role sets are closed, and the probe put the word in the label, which iOS read as "Welcome, slide".

## Screen reader output

Verbatim from the saved runs, section 20 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 20. aria-roledescription
A region described as a slide.
Welcome slide
Welcome to the tour
end of Welcome slide
end of 20. aria-roledescription region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
20. aria-roledescription, Heading
No API; the word slide put in the label
Welcome, slide
A11y probe, Heading.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
20. aria-roledescription. Heading
Compose: none. Views: setRoleDescription
Welcome to the tour (Views). Slide
```

## UIKit

**Rating: None.** Put the word in the label or value. Traits are a closed set.

API: none (none)

## SwiftUI

**Rating: None.** Same as UIKit.

API: none (none)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Welcome, slide", the word coming from the label

## Android Views

**Rating: Exact.** Use `AccessibilityNodeInfoCompat.setRoleDescription()`.

API: `setRoleDescription()`, a compat extra that TalkBack reads; there is no framework API (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Welcome to the tour (Views), Slide" for `setRoleDescription("Slide")`

## Jetpack Compose

**Rating: None.** Put the word in the content description; there is no role-description semantic.

API: none; there is no role-description semantics property and `Role` is a closed set (none)

## React Native

**Rating: None.** Put the word in the label; both role props are closed sets.

API: none; `role` and `accessibilityRole` are both closed sets (none)

## Flutter

**Rating: None.** Put the word in the label.

API: none (none)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Welcome slide" on entering the region, then "Welcome to the tour", "end of Welcome slide"

---

Sources and index: [States and properties](../states-and-properties.md)
