# `aria-labelledby`

## Why

A field or control often has its name written beside it as visible text. Linking the two means a screen reader announces that text as the element's name, so the name people see and the name people hear are the same, and stay the same if the text changes.

## Overview

**On the web:** Names an element from the text of one or more other elements, such as a visible label beside a field.

**On mobile:** Only Android Views has a real link between a label and a field. SwiftUI gives the same result when the field is inside `LabeledContent`. Everywhere else the name has to be written into the field itself.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [Workaround](#uikit) | [Exact](#swiftui) | [Exact](#android-views) | [None](#jetpack-compose) | [None](#react-native) | [None](#flutter) |

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-labelledby).

| Value | What it means |
| --- | --- |
| A list of one or more ids | The elements whose text names this element. There is no default and no fixed list of values |

The specification adds two things.

1. Where no visible label is possible, authors should use `aria-label` instead.

2. Where an element has both, `aria-labelledby` wins.

## Test examples

The test examples for `aria-labelledby` have not been agreed yet. This is what the test apps show today:

1. **A field named by one label**: A text field beside the visible text "Postcode", which should announce its name as "Postcode".

The SwiftUI app builds this two ways, each under its own caption. No app shows a field named by more than one label, which the value allows.

## Developer guidance

Each option below is guidance on how to implement similar behaviours to `aria-labelledby` on each mobile framework. Every "Do" example is the code in the test app for that framework. What a screen reader announces is quoted from the [test results](#test-results).

### iOS

#### UIKit

**Workaround**: There is no API that links one element to another. The name has to be written into the field by hand.

Set the field's `accessibilityLabel` to the text of the visible label. Keep the two in sync if the label text can change.

**A field named by one label**

VoiceOver announces "Postcode" for the label, then "Postcode, text field, double tap to edit" for the field.

Do:
```swift
let label = UILabel()
label.text = "Postcode"

let field = UITextField()
field.borderStyle = .roundedRect
field.accessibilityLabel = "Postcode"
```

Docs: [UIKit: accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

#### SwiftUI

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-labelledby` on the web. This holds only when the field sits inside `LabeledContent`.

Put the field inside `LabeledContent`. VoiceOver names the field from the label, and reads the two as one element.

**A field named by one label**

VoiceOver announces "Postcode, text field, double tap to edit". The label is not a separate stop.

Do:
```swift
LabeledContent("Postcode") {
    TextField("", text: $postcode)
}
```

Do not rely on `.accessibilityLabeledPair(role:id:in:)` to name the field. Heard on 21 November 2026: VoiceOver announced "Postcode" for the label, then "Text field, double tap to edit" for the field, with no name. In September, on iOS 26 and in an earlier test app, the same pairing had been heard as "Postcode, text field".

Don't:
```swift
HStack {
    Text("Postcode")
        .accessibilityLabeledPair(role: .label, id: "postcode", in: namespace)
    TextField("", text: $postcode)
        .accessibilityLabeledPair(role: .content, id: "postcode", in: namespace)
}
```

Docs:
- [SwiftUI: LabeledContent](https://developer.apple.com/documentation/swiftui/labeledcontent)
- [SwiftUI: TextField](https://developer.apple.com/documentation/swiftui/textfield)
- [SwiftUI: accessibilityLabeledPair](https://developer.apple.com/documentation/swiftui/view/accessibilitylabeledpair(role:id:in:))

### Android

#### Android Views

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-labelledby` on the web.

On the label, set `labelFor` to the id of the field. TalkBack then names the field from the label.

**A field named by one label**

TalkBack announces "Postcode" for the label, then "Postcode, edit box for Postcode, double tap to edit text" for the field, followed by its usual hints.

Do:
```kotlin
val field = EditText(context).apply { id = View.generateViewId() }

val label = TextView(context).apply {
    text = "Postcode"
    labelFor = field.id
}
```

Docs: [Android Views: View.setLabelFor](https://developer.android.com/reference/android/view/View#setLabelFor(int))

#### Jetpack Compose

**None**: Nothing links one composable to another. Put the label in the field itself.

Pass the visible label text as the field's own `label`. The label is then part of the field, not a separate element.

**A field named by one label**

TalkBack announces "Edit box, Postcode, double tap to edit text", followed by its usual hints. There is one stop: the label is not announced on its own.

Do:
```kotlin
TextField(
    value = postcode,
    onValueChange = { postcode = it },
    label = { Text("Postcode") }
)
```

Docs: [Jetpack Compose: TextField](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

### React Native

**None**: `aria-labelledby` exists, but it works on Android only. On iOS nothing links a label to a field, and the rating is set by the phone that does worse.

Give the label a `nativeID` and set `aria-labelledby` to it on the field, which names the field on Android. Also set `accessibilityLabel` on the field to the same text, which names it on iOS.

**A field named by one label**

VoiceOver announces "Postcode, text field, double tap to edit" for the field. TalkBack announces "Postcode, edit box for Postcode, double tap to edit text", followed by its usual hints. On Android both settings apply, so the name is said twice.

Do:
```tsx
<Text nativeID="postcode-label">Postcode</Text>
<TextInput
  aria-labelledby="postcode-label"
  accessibilityLabel="Postcode"
  value={postcode}
  onChangeText={setPostcode}
/>
```

Docs:
- [React Native: nativeID](https://reactnative.dev/docs/view#nativeid)
- [React Native: aria-labelledby](https://reactnative.dev/docs/accessibility#aria-labelledby-android)
- [React Native: accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

### Flutter

**None**: Nothing links one widget to another. Put the label in the field itself.

Wrap the field in `Semantics(label: ...)` with the visible label's text.

**A field named by one label**

VoiceOver announces "Postcode" for the label, then "Postcode, text field, double tap to edit" for the field. TalkBack announces "Postcode", then "Edit box, Postcode, double tap to edit text", followed by its usual hints.

Do:
```dart
Row(
  children: [
    const Text('Postcode'),
    Semantics(
      label: 'Postcode',
      child: const TextField(),
    ),
  ],
)
```

Docs:
- [Flutter: Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)
- [Flutter: SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](tests.md), and what was announced in each place is in its results file.

The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Web, macOS, Safari, VoiceOver | [results/web.md](results/web.md) | 21 Nov 2026 |
| iOS, SwiftUI, VoiceOver | [results/swiftui.md](results/swiftui.md) | 21 Nov 2026 |
| iOS, UIKit, VoiceOver | [results/uikit.md](results/uikit.md) | 21 Nov 2026 |
| iOS, React Native, VoiceOver | [results/react-native-ios.md](results/react-native-ios.md) | 21 Nov 2026 |
| iOS, Flutter, VoiceOver | [results/flutter-ios.md](results/flutter-ios.md) | 21 Nov 2026 |
| Android, Jetpack Compose, TalkBack | [results/compose.md](results/compose.md) | 21 Nov 2026 |
| Android, Android Views, TalkBack | [results/views.md](results/views.md) | 21 Nov 2026 |
| Android, React Native, TalkBack | [results/react-native-android.md](results/react-native-android.md) | 21 Nov 2026 |
| Android, Flutter, TalkBack | [results/flutter-android.md](results/flutter-android.md) | 21 Nov 2026 |

Source: [Appt accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label).

Back to [all attributes](../README.md).
