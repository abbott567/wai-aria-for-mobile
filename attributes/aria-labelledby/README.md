# `aria-labelledby`

## Why

A field or control often has visible text nearby which could act as its name. Assigning the visible text as the name means a screen reader announces it when focusing the element. So, the label people see and the name people hear are the same, and they stay in sync if the visible text changes.

## Overview

**On the web:** Names an element from the text of one or more other elements, such as a visible label beside a field.

**On mobile:** Android Views has a real link between a label and a field, and from Android 16 it can link a field to more than one label. React Native has a link on Android for a single label. In SwiftUI, `LabeledContent` names a field from one label, but not from two. Everywhere else the name has to be written into the field itself.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [Workaround](#uikit) | [Workaround](#swiftui) | [Exact](#android-views) | [Workaround](#jetpack-compose) | [Workaround](#react-native) | [Workaround](#flutter) |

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

1. **Named by one text element** (`aria-labelledby="postcode-label"`): A text field with the visible text "Postcode" beside it, which should announce its name as "Postcode".

2. **Named by two text elements** (`aria-labelledby="amount-label amount-unit"`): A text field with the visible text "Amount" before it and "in pounds" after it, which should announce its name as "Amount in pounds".

The SwiftUI app also shows two mistakes, and the Android Views app one, each under a caption that starts "Don't", so that what goes wrong can be heard.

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

VoiceOver announces "Amount", then "Amount in pounds, text field, double tap to edit" for the field, then "In pounds".

Do:
```swift
let amount = UITextField()
amount.borderStyle = .roundedRect
amount.accessibilityLabel = "Amount in pounds"
```

Docs: [UIKit: accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

#### SwiftUI

**Workaround**: There is an API for connecting a single label, but not for connecting more than one. You can use `LabeledContent` for a single label and it will name the field from it, as `aria-labelledby` does, but a name made up of several text elements has to be written into the field by hand.

Where there is one label, put the field inside `LabeledContent`. VoiceOver names the field from the label, and announces the two as a single element. This is slightly different, as using `aria-labelledby` on the web will still keep them as separate nodes in the accessibility tree.

When combining more than one text element, set the field's `accessibilityLabel` to the whole name.

**Named by one text element**

VoiceOver announces "Postcode, text field, double tap to edit". The label is not a separate stop.

Do:
```swift
LabeledContent("Postcode") {
    TextField("", text: $postcode)
}
```

Do not rely on `.accessibilityLabeledPair(role:id:in:)` to name the field. When tested in November 2026, VoiceOver announced "Postcode" for the label, then "Text field, double tap to edit" for the field, with no name.

Don't:
```swift
HStack {
    Text("Postcode")
        .accessibilityLabeledPair(role: .label, id: "postcode", in: namespace)
    TextField("", text: $postcode)
        .accessibilityLabeledPair(role: .content, id: "postcode", in: namespace)
}
```

**Named by two text elements**

`LabeledContent` takes one label, so the name is written into the field. Keep the name in sync with the visible text if it can change.

VoiceOver announces each element separately, as three separate stops:

1. "Amount"
2. "Amount in pounds, text field, double tap to edit"
3. "In pounds"

Do:
```swift
HStack {
    Text("Amount")
    TextField("", text: $amount)
        .accessibilityLabel("Amount in pounds")
    Text("in pounds")
}
```

Do not put anything beside the field inside `LabeledContent`, such as the second text. The field will then not be named at all. When tested in November 2026, VoiceOver announced "Text field, double tap to edit" for the field, meaning the text did not label the field as expected.

Don't:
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

Docs:
- [SwiftUI: LabeledContent](https://developer.apple.com/documentation/swiftui/labeledcontent)
- [SwiftUI: TextField](https://developer.apple.com/documentation/swiftui/textfield)
- [SwiftUI: accessibilityLabel](https://developer.apple.com/documentation/swiftui/view/accessibilitylabel(_:))
- [SwiftUI: accessibilityLabeledPair](https://developer.apple.com/documentation/swiftui/view/accessibilitylabeledpair(role:id:in:))

### Android

#### Android Views

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-labelledby` on the web. For one label, use `labelFor`, which works on every version of Android. For more than one, use `addLabeledBy`, which needs Android 16 or later. On older phones, only one label can be linked.

On the label, set `labelFor` to the id of the field. TalkBack then names the field from the label.

**Named by one text element**

TalkBack announces "Postcode" for the label, then "Edit box for Postcode, double tap to edit text" for the field, followed by its usual hints.

Do:
```kotlin
val field = EditText(context).apply { id = View.generateViewId() }

val label = TextView(context).apply {
    text = "Postcode"
    labelFor = field.id
}
```

**Named by two text elements**

Android 16 added a way for a field to have more than one label: add each text to the field's list of labels with `addLabeledBy`. It works only on phones running Android 16 or later, and the app has to be built against Android 16.

TalkBack announces "Amount" for the first text, then "Edit box for Amount in pounds, double tap to edit text" for the field, followed by its usual hints, then "In pounds".

Do:
```kotlin
val before = TextView(context).apply { text = "Amount" }
val after = TextView(context).apply { text = "in pounds" }

val amount = EditText(context).apply {
    accessibilityDelegate = object : View.AccessibilityDelegate() {
        override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfo) {
            super.onInitializeAccessibilityNodeInfo(host, info)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA) {
                info.addLabeledBy(before)
                info.addLabeledBy(after)
            }
        }
    }
}
```

Do not point more than one text element at the field with `labelFor`. Android links the field to one of them only. When tested in November 2026, TalkBack announced "Edit box for Amount" only, it did not announce "in pounds" as part of the field's name.

Don't:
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

Docs:
- [Android Views: View.setLabelFor](https://developer.android.com/reference/android/view/View#setLabelFor(int))
- [Android Views: AccessibilityNodeInfo.addLabeledBy](https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#addLabeledBy(android.view.View))

#### Jetpack Compose

**Workaround**: There is no API to link one element to another. Put the label in the field itself instead.

Pass the visible label text as the field's own `label`. The label then becomes part of the field, not a separate element.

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

The suffix is supplied using the `suffix` arg. However, a Material text field with a label shows its suffix only once it is being edited or it has text in it, which could be a usability issue as the suffix is only announced as part of the name whilst it is visible. It is not announced by TalkBack when the field is empty and not being edited.

Before the field is edited, TalkBack announces "Edit box, Amount, double tap to edit text", followed by its usual hints. While it is being edited, TalkBack announces "Editing, edit box, amount in pounds".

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

**Workaround**: On Android, `aria-labelledby` links a field to one label. On iOS nothing links them, so the name has to be written into the field with `accessibilityLabel`. A name made from more than one text has to be written in on both phones, because Android only links the first one.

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

`aria-labelledby` takes one id, so the list of two goes in `accessibilityLabelledBy`. React Native's own source says that on Android only the first id in the list is used.

VoiceOver announces "Amount in pounds, text field, double tap to edit" for the field. TalkBack announces "Amount in pounds, edit box for Amount, double tap to edit text", followed by its usual hints.

On Android, the announcement "Edit box for Amount" shows that Android will only link the field to the first ID. "In pounds" is only announced because it is also written into `accessibilityLabel`.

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

**Reading order on the iPhone**

On the iPhone, VoiceOver reached each field before its label, even though the label comes first on screen and in the code. This was heard on 21 and 23 November 2026, with both examples: the "Amount" field came before both "Amount" and "in pounds". The names were read correctly; only the order was back to front. A way to fix it has not been tested.

Docs:
- [React Native: nativeID](https://reactnative.dev/docs/view#nativeid)
- [React Native: aria-labelledby](https://reactnative.dev/docs/accessibility#aria-labelledby-android)
- [React Native: accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

### Flutter

**Workaround**: There is no API to link one element to another. Put the label in the field itself instead.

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

TalkBack announces "Amount", then "Edit box, Amount in pounds, double tap to edit text" for the field, followed by its usual hints, then "In pounds". VoiceOver announces "Amount", then "Amount in pounds, text field, double tap to edit", then "In pounds".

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

| Platform | Results | Date |
| --- | --- | --- |
| Web, macOS, Safari, VoiceOver | [results/web.md](results/web.md) | 23 Nov 2026 |
| iOS, SwiftUI, VoiceOver | [results/swiftui.md](results/swiftui.md) | 22 Nov 2026 |
| iOS, UIKit, VoiceOver | [results/uikit.md](results/uikit.md) | 23 Nov 2026 |
| iOS, React Native, VoiceOver | [results/react-native-ios.md](results/react-native-ios.md) | 23 Nov 2026 |
| iOS, Flutter, VoiceOver | [results/flutter-ios.md](results/flutter-ios.md) | 23 Nov 2026 |
| Android, Jetpack Compose, TalkBack | [results/compose.md](results/compose.md) | 23 Nov 2026 |
| Android, Android Views, TalkBack | [results/views.md](results/views.md) | 23 Nov 2026 |
| Android, React Native, TalkBack | [results/react-native-android.md](results/react-native-android.md) | 23 Nov 2026 |
| Android, Flutter, TalkBack | [results/flutter-android.md](results/flutter-android.md) | 23 Nov 2026 |

Source: [Appt accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label).

Back to [all attributes](../README.md).
