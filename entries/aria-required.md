# `aria-required`

A required field. Nothing native; put it in the label.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| None | None | None | None | None | None | **None** |

## What the tests show

The web says "Name required edit text". Every native platform read only what was in the label, "Name (required), Text field" on iOS and "Edit box, Name (required)" on Android. Flutter's required flag reaches only the web.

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

## UIKit

**Rating: None.** Add "required" to the label.

API: none; add to the label (workaround)

## SwiftUI

**Rating: None.** Add it to the label.

API: none (workaround)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Name (required), Text field, Double-tap to edit."

## Android Views

**Rating: None.** Add it to the label or hint text.

API: none known (workaround)

## Jetpack Compose

**Rating: None.** Add it to the `TextField` label.

API: none (workaround)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Edit box, Name (required)"; the word comes only from the label

## React Native

**Rating: None.** Add it to the label.

API: none (workaround)

## Flutter

**Rating: None.** Add it to the label; `isRequired` is ignored by both mobile bridges.

API: `Semantics(isRequired:)` exists but neither mobile bridge reads it (workaround)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Name required edit text"

---

Sources and index: [States and properties](../states-and-properties.md)
