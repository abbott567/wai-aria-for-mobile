# `aria-required`

**On the web:** Marks a field as required.

A web screen reader said: "Name required edit text"

**In short:** A required field. Nothing native; put it in the label.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put required in the label.** Add "required" to the field's `accessibilityLabel`, for example "Name, required".

Docs: [accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

#### SwiftUI

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put required in the label.** Add it to the label.

Docs: [accessibilityLabel](https://developer.apple.com/documentation/swiftui/view/accessibilitylabel(_:))

What the user hears with VoiceOver: "Name (required), Text field, from the label"

### Android

#### Android Views

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put required in the label or hint.** Add it to the field's label or hint text.

Docs: [View.setContentDescription](https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence))

#### Jetpack Compose

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put required in the label.** Add it to the `TextField` label.

Docs: [TextField](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

What the user hears with TalkBack: "Edit box, Name (required), from the label"

### React Native

#### React Native

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put required in the label.** Add it to the `accessibilityLabel`.

Docs: [accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

### Flutter

#### Flutter

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put required in the label.** Add it to the label; `isRequired` is ignored by both mobile bridges.

Docs: [SemanticsProperties.isRequired](https://api.flutter.dev/flutter/semantics/SemanticsProperties/isRequired.html)

## Why

The web says "Name required edit text". Every native platform read only what was in the label, "Name (required), Text field" on iOS and "Edit box, Name (required)" on Android. Flutter's required flag reaches only the web.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| None | None | None | None | None | None | **None** |

## Screen reader output

Verbatim from the saved runs, section 19 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 19. aria-required
A required name field.
Name
Name required edit text
end of 19. aria-required region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
19. aria-required, Heading
Name (required), Text field, Double-tap to edit.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
19. aria-required. Heading. Out of list
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
Edit box. Name (required)
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
Name (required) (Views). Edit box
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Name (required), Text field, Double-tap to edit."
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Edit box, Name (required)"; the word comes only from the label
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Name required edit text"

---

Sources and index: [States and properties](../states-and-properties.md)
