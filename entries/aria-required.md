# `aria-required`

**On the web:** Marks a field as required.

A web screen reader said: "Name required edit text"

**In short:** A required field. Nothing native; put it in the label.

## What to ask for

### iOS

- **UIKit: No.** Add "required" to the label. API: none; add to the label.
- **SwiftUI: No.** Add it to the label. API: none.

What the user hears with VoiceOver: "Name (required), Text field, from the label"

### Android

- **Android Views: No.** Add it to the label or hint text. API: none known.
- **Jetpack Compose: No.** Add it to the `TextField` label. API: none.

What the user hears with TalkBack: "Edit box, Name (required), from the label"

### React Native

- **React Native: No.** Add it to the label. API: none.

### Flutter

- **Flutter: No.** Add it to the label; `isRequired` is ignored by both mobile bridges. API: `Semantics(isRequired:)` exists but neither mobile bridge reads it.

## Why

The web says "Name required edit text". Every native platform read only what was in the label, "Name (required), Text field" on iOS and "Edit box, Name (required)" on Android. Flutter's required flag reaches only the web.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| None | None | None | None | None | None | **None** |

## Screen reader output

Verbatim from the saved runs, section 19 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 19. aria-required
A required name field.
Name
Name required edit text
end of 19. aria-required region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
19. aria-required, Heading
No API; required in the label
Name (required), Text field, Double-tap to edit.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
19. aria-required. Heading. Out of list
No API; required in the label
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
Edit box. Name (required)
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Name (required), Text field, Double-tap to edit."
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Edit box, Name (required)"; the word comes only from the label
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Name required edit text"

---

Sources and index: [States and properties](../states-and-properties.md)
