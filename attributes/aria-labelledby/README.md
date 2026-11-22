# `aria-labelledby`

**On the web:** Names an element from the text of another element, such as a visible label beside a field.

A web screen reader said: "Postcode edit text"

**In short:** Naming one element from another. Real on Android Views, and on SwiftUI when the field is inside `LabeledContent`; absent on Compose, React Native's iOS side and Flutter.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [Workaround](#uikit) | [Exact](#swiftui) | [Exact](#android-views) | [None](#jetpack-compose) | [None](#react-native) | [None](#flutter) |

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-labelledby).

| Value | What it means |
| --- | --- |
| A list of one or more ids | The elements whose text names this element. There is no default and no fixed list of values |

The specification adds two things. Where no visible label is possible, authors should use `aria-label` instead. And where an element has both, `aria-labelledby` wins.

**Still to do:** agree the examples every app must show so that each of these values is covered, and check the apps against that list.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Write the label into the field.** There is no reference between elements in UIKit, so set the field's `accessibilityLabel` to the text of the visible label, for example "Postcode". VoiceOver then reads "Postcode, text field". Keep the two in sync if the label text can change.

Docs: [accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

#### SwiftUI

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear. This holds only when the field sits inside `LabeledContent`. Pairing the label with the field, which is the other way SwiftUI offers, did not name the field.

**Use LabeledContent.** Put the field inside `LabeledContent("Postcode") { TextField(...) }`. This is what makes SwiftUI Exact here. VoiceOver reads one element, "Postcode, text field", named from the label, and the label is not a separate stop.

Docs: [LabeledContent](https://developer.apple.com/documentation/swiftui/labeledcontent), [TextField](https://developer.apple.com/documentation/swiftui/textfield)

**Warning: Pair the label with the field.** Do not rely on `.accessibilityLabeledPair(role:id:in:)` to name a field. With `role: .label` on the label and `role: .content` on the field, VoiceOver on iOS 27 read the field as "Text field", with no name, and "Postcode" as a separate stop before it. In September, on iOS 26 and in an earlier test app, the same pairing had been heard as "Postcode, text field".

Docs: [accessibilityLabeledPair](https://developer.apple.com/documentation/swiftui/view/accessibilitylabeledpair(role:id:in:))

What the user hears with VoiceOver: "Postcode, Text field"

### Android

#### Android Views

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set labelFor.** On the label `TextView`, set `labelFor` to the id of the field (or call `setLabeledBy()` on the field's node). TalkBack reads the field as "Postcode, edit box for Postcode".

Docs: [TextView](https://developer.android.com/reference/android/widget/TextView), [View.setLabelFor](https://developer.android.com/reference/android/view/View#setLabelFor(int)), [AccessibilityNodeInfoCompat.setLabeledBy](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setLabeledBy(android.view.View))

#### Jetpack Compose

**None.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put the label in the field.** Compose has no way to link two composables, so pass the visible label text as the field's own `label` parameter, `TextField(label = { Text("Postcode") })`, or set `contentDescription` on the field. TalkBack reads "Edit box, Postcode".

Docs: [TextField](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [contentDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Edit box for Postcode"

### React Native

**None.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Label by id on Android, label text on iOS.** Give the label a `nativeID` and set `aria-labelledby` to it on the field; that works on Android only. Also set `accessibilityLabel` on the field to the same text so iOS is named too. With both set, TalkBack says the name twice, "Postcode, edit box for Postcode", and VoiceOver says it once, "Postcode, text field".

Docs: [nativeID](https://reactnative.dev/docs/view#nativeid), [aria-labelledby](https://reactnative.dev/docs/accessibility#aria-labelledby-android), [accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

### Flutter

**None.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put the label in the field.** Give the field its own `Semantics(label:)` with the visible label's text. There is no element reference in Flutter's mobile bridges.

Docs: [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html), [SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)

## Why

The web, Android Views and SwiftUI all produced a field named by a separate label: "Postcode edit text", "Edit box for Postcode" and "Postcode, text field". The SwiftUI result went beyond Apple's documentation, which describes the labelled pair as a navigation aid; on iOS 26 it named the field. In the current test app on iOS 27 it did not: the paired field was read as "Text field", and only `LabeledContent` gave "Postcode, text field". UIKit has no reference at all, so the label text has to be written into the field's own label. Compose has no way to link two composables, which Appt confirms with an open Google issue; React Native's prop is Android only; Flutter has no reference. The entry rates None overall because three platforms have nothing, not because the idea fails where it exists.

## Tested by hand

Every result below is a person's own test with a real screen reader. The tests are in [tests.md](tests.md).

| Where | What was said | Tested |
| --- | --- | --- |
| Web example, Safari on the Mac | [results/web.md](results/web.md) | 21 Nov 2026 |
| ARIA SwiftUI, iPhone | [results/swiftui.md](results/swiftui.md) | 21 Nov 2026 |
| ARIA UIKit, iPhone | [results/uikit.md](results/uikit.md) | 21 Nov 2026 |
| ARIA RN, iPhone | [results/react-native-ios.md](results/react-native-ios.md) | 21 Nov 2026 |
| ARIA Flutter, iPhone | [results/flutter-ios.md](results/flutter-ios.md) | 21 Nov 2026 |
| ARIA Compose, Pixel | [results/compose.md](results/compose.md) | 21 Nov 2026 |
| ARIA Views, Pixel | [results/views.md](results/views.md) | 21 Nov 2026 |
| ARIA RN, Pixel | [results/react-native-android.md](results/react-native-android.md) | 21 Nov 2026 |
| ARIA Flutter, Pixel | [results/flutter-android.md](results/flutter-android.md) | 21 Nov 2026 |

Earlier listening notes and the machine's recordings for this attribute are in the archive, on its [old evidence page](../../archive/before-reset/dist/evidence/aria-labelledby.md). They have not been checked against these tests.

Source: [Appt accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label).

Back to [all attributes](../README.md).
