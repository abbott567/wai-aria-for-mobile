# `aria-roledescription`

**On the web:** Replaces the role word with a custom one, such as slide instead of region.

A web screen reader said: "Welcome slide"

**In short:** A custom role word. Android Views only.

## What to ask for

### iOS

- **UIKit: No.** Put the word in the label or value. Traits are a closed set. API: none.
- **SwiftUI: No.** Same as UIKit. API: none.

What the user hears with VoiceOver: "Welcome, slide, from the label"

### Android

- **Android Views: Yes, and it sounds the same.** Use `AccessibilityNodeInfoCompat.setRoleDescription()`. API: `setRoleDescription()`, a compat extra that TalkBack reads; there is no framework API.
- **Jetpack Compose: No.** Put the word in the content description; there is no role-description semantic. API: none; there is no role-description semantics property and `Role` is a closed set.

What the user hears with TalkBack: "Welcome to the tour, Slide"

### React Native

- **React Native: No.** Put the word in the label; both role props are closed sets. API: none; `role` and `accessibilityRole` are both closed sets.

### Flutter

- **Flutter: No.** Put the word in the label. API: none.

## Why

The web says "Welcome slide". Android Views' role description was spoken as a real role, "Welcome to the tour, Slide". Nothing else has one: the other platforms' role sets are closed, and the probe put the word in the label, which iOS read as "Welcome, slide".

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| None | None | Exact | None | None | None | **None** |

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

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Welcome, slide", the word coming from the label
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Welcome to the tour (Views), Slide" for `setRoleDescription("Slide")`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Welcome slide" on entering the region, then "Welcome to the tour", "end of Welcome slide"

---

Sources and index: [States and properties](../states-and-properties.md)
