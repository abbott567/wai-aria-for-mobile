# `aria-labelledby`

**On the web:** Names an element from the text of another element, such as a visible label beside a field.

A web screen reader said: "Postcode edit text"

**In short:** Naming one element from another. Real on Android Views and SwiftUI, absent on Compose, React Native's iOS side and Flutter.

## What to ask for

### iOS

- **UIKit: Only by a workaround.** Write the label text into the field's `accessibilityLabel` yourself. There is no reference to another element. API: none; concatenate into `accessibilityLabel`.
- **SwiftUI: Yes, and it sounds the same.** Pair the label and the field with `.accessibilityLabeledPair(role:id:in:)`; VoiceOver then names the field from the label. `LabeledContent` does the same for a label and input in a form. API: `.accessibilityLabeledPair()` (iOS 14+), which names the content from the label; `LabeledContent` for an input and its label.

What the user hears with VoiceOver: "Postcode, Text field"

### Android

- **Android Views: Yes, and it sounds the same.** Set `labelFor` on the label view, or `setLabeledBy()` on the node. TalkBack names the field "Edit box for Postcode". API: `labelFor` / `setLabeledBy()`.
- **Jetpack Compose: No.** Put the label text in the field itself: `TextField(label = ...)`, or a `contentDescription`. Nothing links two composables. API: none; Appt confirms there is no way to link a label to another composable and points to an open Google issue.

What the user hears with TalkBack: "Edit box for Postcode"

### React Native

- **React Native: No.** Use `aria-labelledby` with a `nativeID` for Android, and give the field an `accessibilityLabel` as well so iOS is covered. API: `aria-labelledby` / `accessibilityLabelledBy`, Android only.

### Flutter

- **Flutter: No.** Give the field its own `label:`. There is no element reference; `traversalParentIdentifier` is reading order, not naming. API: none; no element reference exists, `traversalParentIdentifier` is reading order.

## Why

The web, Android Views and SwiftUI all produced a field named by a separate label: "Postcode edit text", "Edit box for Postcode" and "Postcode, text field". The SwiftUI result went beyond Apple's documentation, which describes the labelled pair as a navigation aid; on iOS 26 it named the field. UIKit has no reference at all, so the label text has to be written into the field's own label. Compose has no way to link two composables, which Appt confirms with an open Google issue; React Native's prop is Android only; Flutter has no reference. The entry rates None overall because three platforms have nothing, not because the idea fails where it exists.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Exact | Exact | None | None | None | **None** |

## Screen reader output

Verbatim from the saved runs, section 2 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 2. aria-labelledby
A text field named by a separate visible text node.
Postcode
Postcode edit text
end of 2. aria-labelledby region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
2. aria-labelledby, Heading.
SwiftUl: accessibility Labeled Pair, and Labeled Content
Text field, Double-tap to edit.
Postcode
Postcode (Labeled Content), Text field, Double-tap to edit.
Ulkit: label concatenated into accessibility Label
Postcode, Text field, Double-tap to edit.
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Postcode, text field, double tap to edit" with the label written into `accessibilityLabel`
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Postcode, text field" for the `accessibilityLabeledPair` content; "Postcode, labelled content, text field, double tap to edit" for `LabeledContent` whose label text was "Postcode (LabeledContent)"
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Postcode, edit box for Postcode, double tap to edit text, double tap and hold to long press, actions available" with `labelFor`
- **Web:** Safari on macOS with VoiceOver, 25 Sep 2026: "Postcode, Postcode, edit text"

---

Sources and index: [Appt accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label), [States and properties](../states-and-properties.md)
