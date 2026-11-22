# `aria-labelledby`

## Why

A field or control often has visible text nearby which could act as it's name. Assigning the visible text as the name means a screen reader announces it when focusing the element. So, the label people see and the name people hear are the same, and they stay in sync if the visible text changes.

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

The value is a list of one or more ids, so every test app has the following two examples:

1. **Named by one text element**: A text field with the visible text "Postcode" beside it, which should announce its name as "Postcode".

2. **Named by two text elements**: A text field with the visible text "Amount" before it and "in pounds" after it, which should announce its name as "Amount in pounds".

The SwiftUI app also shows a mistake, under a caption that starts "Don't", so that the incorrect implementation goes wrong can be heard.

## Developer guidance

Each option below is guidance on how to implement similar behaviours to `aria-labelledby` on each mobile framework. Every "Do" example is the code in the test app for that framework. What a screen reader announces is quoted from the [test results](#test-results).

### iOS

#### UIKit

**Workaround**: There is no API that links one element to another. The name has to be written into the field by hand.

Set the field's `accessibilityLabel` to the text of the visible label. Keep the two in sync if the label text can change.

**Named by one text element**

VoiceOver announces "Postcode" for the label, then "Postcode, text field, double tap to edit" for the field.

Do:
```swift
let label = UILabel()
label.text = "Postcode"

let field = UITextField()
field.borderStyle = .roundedRect
field.accessibilityLabel = "Postcode"
```

**Named by two text elements**

Not tested yet.

Do:
```swift
let amount = UITextField()
amount.borderStyle = .roundedRect
amount.accessibilityLabel = "Amount in pounds"
```

Docs: [UIKit: accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

#### SwiftUI

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-labelledby` on the web. This holds only when the field sits inside `LabeledContent`.

Put the field inside `LabeledContent`. VoiceOver names the field from the label, and reads the two as one element.

**Named by one text element**

VoiceOver announces "Postcode, text field, double tap to edit". The label is not a separate stop.

Do:
```swift
LabeledContent("Postcode") {
    TextField("", text: $postcode)
}
```

**Named by two text elements**

Not tested yet. `LabeledContent` takes one label, so the second text is put beside the field, inside it.

Do:
```swift
LabeledContent {
    HStack {
        TextField("", text: $amount)
        Text("in pounds")
    }
} label: {
    Text("Amount")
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

**Named by one text element**

TalkBack announces "Postcode" for the label, then "Postcode, edit box for Postcode, double tap to edit text" for the field, followed by its usual hints.

Do:
```kotlin
val field = EditText(context).apply { id = View.generateViewId() }

val label = TextView(context).apply {
    text = "Postcode"
    labelFor = field.id
}
```

**Named by two text elements**

Not tested yet. Both texts point at the field with `labelFor`.

Do:
```kotlin
val amount = EditText(context).apply { id = View.generateViewId() }

val before = TextView(context).apply {
    text = "Amount"
    labelFor = amount.id
}
val after = TextView(context).apply {
    text = "in pounds"
    labelFor = amount.id
}
```

Docs: [Android Views: View.setLabelFor](https://developer.android.com/reference/android/view/View#setLabelFor(int))

#### Jetpack Compose

**None**: Nothing links one composable to another. Put the label in the field itself.

Pass the visible label text as the field's own `label`. The label is then part of the field, not a separate element.

**Named by one text element**

TalkBack announces "Edit box, Postcode, double tap to edit text", followed by its usual hints. There is one stop: the label is not announced on its own.

Do:
```kotlin
TextField(
    value = postcode,
    onValueChange = { postcode = it },
    label = { Text("Postcode") }
)
```

**Named by two text elements**

Not tested yet. The second text is the field's own `suffix`.

Do:
```kotlin
TextField(
    value = amount,
    onValueChange = { amount = it },
    label = { Text("Amount") },
    suffix = { Text("in pounds") }
)
```

Docs: [Jetpack Compose: TextField](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

### React Native

**None**: `aria-labelledby` exists, but it works on Android only. On iOS nothing links a label to a field, and the rating is set by the phone that does worse.

Give the label a `nativeID` and set `aria-labelledby` to it on the field, which names the field on Android. Also set `accessibilityLabel` on the field to the same text, which names it on iOS.

**Named by one text element**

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

**Named by two text elements**

Not tested yet. `aria-labelledby` takes one id, so the list of two goes in `accessibilityLabelledBy`. React Native's own source says that on Android only the first id in the list is used.

Do:
```tsx
<Text nativeID="amount-label">Amount</Text>
<TextInput
  accessibilityLabelledBy={['amount-label', 'amount-unit']}
  accessibilityLabel="Amount in pounds"
  value={amount}
  onChangeText={setAmount}
/>
<Text nativeID="amount-unit">in pounds</Text>
```

Docs:
- [React Native: nativeID](https://reactnative.dev/docs/view#nativeid)
- [React Native: aria-labelledby](https://reactnative.dev/docs/accessibility#aria-labelledby-android)
- [React Native: accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

### Flutter

**None**: Nothing links one widget to another. Put the label in the field itself.

Wrap the field in `Semantics(label: ...)` with the visible label's text.

**Named by one text element**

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

**Named by two text elements**

Not tested yet.

Do:
```dart
Row(
  children: [
    const Text('Amount'),
    Semantics(
      label: 'Amount in pounds',
      child: const TextField(),
    ),
    const Text('in pounds'),
  ],
)
```

Docs:
- [Flutter: Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)
- [Flutter: SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](tests.md), and what was announced in each place is in its results file.

The tests cover screen readers only. Voice control has not been tested.

Still to test: the "Named by two text elements" example everywhere.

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
