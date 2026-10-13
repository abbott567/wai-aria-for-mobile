# `aria-labelledby`

**On the web:** Names an element from the text of another element, such as a visible label beside a field.

A web screen reader said: "Postcode edit text"

**In short:** Naming one element from another. Real on Android Views and SwiftUI, absent on Compose, React Native's iOS side and Flutter.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Write the label into the field.** There is no reference between elements in UIKit, so set the field's `accessibilityLabel` to the text of the visible label, for example "Postcode". VoiceOver then reads "Postcode, text field". Keep the two in sync if the label text can change.

Docs: [accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Pair the label with the field.** Wrap both views in a namespace and add `.accessibilityLabeledPair(role: .label, id: "postcode", in: ns)` to the label and `.accessibilityLabeledPair(role: .content, id: "postcode", in: ns)` to the field. VoiceOver names the field from the label, "Postcode, text field".

Docs: [accessibilityLabeledPair](https://developer.apple.com/documentation/swiftui/view/accessibilitylabeledpair(role:id:in:))

**Use LabeledContent.** In a form, `LabeledContent("Postcode") { TextField(...) }` gives the field the label's name with no extra work.

Docs: [LabeledContent](https://developer.apple.com/documentation/swiftui/labeledcontent), [TextField](https://developer.apple.com/documentation/swiftui/textfield)

What the user hears with VoiceOver: "Postcode, Text field"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set labelFor.** On the label `TextView`, set `labelFor` to the id of the field (or call `setLabeledBy()` on the field's node). TalkBack reads the field as "Postcode, edit box for Postcode".

Docs: [TextView](https://developer.android.com/reference/android/widget/TextView), [View.setLabelFor](https://developer.android.com/reference/android/view/View#setLabelFor(int)), [AccessibilityNodeInfoCompat.setLabeledBy](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setLabeledBy(android.view.View))

#### Jetpack Compose

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put the label in the field.** Compose has no way to link two composables, so pass the visible label text as the field's own `label` parameter, `TextField(label = { Text("Postcode") })`, or set `contentDescription` on the field. TalkBack reads "Edit box, Postcode".

Docs: [TextField](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [contentDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Edit box for Postcode"

### React Native

#### React Native

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Label by id on Android, label text on iOS.** Give the label a `nativeID` and set `aria-labelledby` to it on the field; that works on Android only. Also set `accessibilityLabel` on the field to the same text so iOS is named too.

Docs: [nativeID](https://reactnative.dev/docs/view#nativeid), [aria-labelledby](https://reactnative.dev/docs/accessibility#aria-labelledby-android), [accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

### Flutter

#### Flutter

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put the label in the field.** Give the field its own `Semantics(label:)` with the visible label's text. There is no element reference in Flutter's mobile bridges.

Docs: [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html), [SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)

## Why

The web, Android Views and SwiftUI all produced a field named by a separate label: "Postcode edit text", "Edit box for Postcode" and "Postcode, text field". The SwiftUI result went beyond Apple's documentation, which describes the labelled pair as a navigation aid; on iOS 26 it named the field. UIKit has no reference at all, so the label text has to be written into the field's own label. Compose has no way to link two composables, which Appt confirms with an open Google issue; React Native's prop is Android only; Flutter has no reference. The entry rates None overall because three platforms have nothing, not because the idea fails where it exists.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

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
Text field, Double-tap to edit.
Postcode
Postcode (Labeled Content), Text field, Double-tap to edit.
Postcode (Labeled Content), Text field, , Double-tap to edit.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
2. aria-labelledby. Heading
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
Edit box. Postcode
Postcode (Views)
(hint) Double-tap to edit text.. Double-tap and hold to long press.. Actions available; use Tap with three fingers to view.
Edit box for Postcode (Views)
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Postcode, text field, double tap to edit" with the label written into `accessibilityLabel`
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Postcode, text field" for the `accessibilityLabeledPair` content; "Postcode, labelled content, text field, double tap to edit" for `LabeledContent` whose label text was "Postcode (LabeledContent)"
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Postcode, edit box for Postcode, double tap to edit text, double tap and hold to long press, actions available" with `labelFor`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "Edit box, Postcode" for `TextField(label = ...)`
- **Web:** Safari on macOS with VoiceOver, 25 Sep 2026: "Postcode, Postcode, edit text"

---

Sources and index: [Appt accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label), [States and properties](../states-and-properties.md)
