# `aria-label`

## Why

Every platform has a property that gives an element an accessible name. This allows screen readers to announce something meaningful for people who are visually impaired, and allows people using voice controllers to use "say what you see" features.

## Overview

**On the web:** Gives an element an accessible name that replaces its content. The name is announced by screen readers and used for "say what you see" features when using voice recognition.

**On mobile:** Behaviour can be replicated exactly, though it can be a little trickier on Jetpack Compose.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [Exact](#uikit) | [Exact](#swiftui) | [Exact](#android-views) | [Exact](#jetpack-compose) | [Exact](#react-native) | [Exact](#flutter) |

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-label).

| Value | What it means |
| --- | --- |
| A string | The text that names the element. There is no default and no fixed list of values |

The specification adds two things.

1. If the label text is already visible on the screen, authors should name the element from it with `aria-labelledby` and not repeat it in `aria-label`.

2. Where an element has both, `aria-labelledby` wins.

## Test examples

A string has no list of values to cover. What matters is the two things a label can do, so every test app has the following two examples:

1. **An icon with no text** (`aria-label="Search"`): An icon-only button which should announce its name as "Search".

2. **Visible text replaced** (`aria-label="Close"`): A button that shows the letter "X", but should announce its name as "Close".

## Developer guidance

Each option below is guidance on how to implement similar behaviours to `aria-label` on each mobile framework. Every "Do" example is the code in the test app for that framework. What a screen reader announces is quoted from the [test results](#test-results).

### iOS

#### UIKit

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web.

Give the element a descriptive `accessibilityLabel`. VoiceOver will announce the assigned label along with the element's role.

**An icon with no text**

VoiceOver announces "Search, button".

Do:
```swift
let search = UIButton(type: .system)
search.setImage(UIImage(systemName: "magnifyingglass"), for: .normal)
search.accessibilityLabel = "Search"
```

**Visible text replaced**

VoiceOver announces "Close, button". The "X" is not read.

Do:
```swift
let close = UIButton(type: .system)
close.setTitle("X", for: .normal)
close.accessibilityLabel = "Close"
```

Docs: [UIKit: accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

#### SwiftUI

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web.

Add `.accessibilityLabel()` to the element. VoiceOver will announce the assigned label along with the element's role.

**An icon with no text**

VoiceOver announces "Search, button".

Do:
```swift
Button { } label: { Image(systemName: "magnifyingglass") }
    .accessibilityLabel("Search")
```

**Visible text replaced**

VoiceOver announces "Close, button". The "X" is not read.

Do:
```swift
Button("X") { }
    .accessibilityLabel("Close")
```

Docs: [SwiftUI: accessibilityLabel](https://developer.apple.com/documentation/swiftui/view/accessibilitylabel(_:))

### Android

#### Android Views

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web.

Set `contentDescription` on the element. TalkBack will announce the assigned label along with the element's role.

**An icon with no text**

TalkBack announces "Search, button, double tap to activate".

Do:
```kotlin
ImageButton(context).apply {
    setImageResource(android.R.drawable.ic_menu_search)
    contentDescription = "Search"
}
```

**Visible text replaced**

TalkBack announces "Close, button, double tap to activate". The "X" is not read.

Do:
```kotlin
Button(context).apply {
    text = "X"
    contentDescription = "Close"
}
```

Docs: [Android Views: View.setContentDescription](https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence))

#### Jetpack Compose

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web. It takes more care than the other frameworks, because the two examples need two different calls.

**An icon with no text**

If the control is an `Icon` or `Image`, pass `contentDescription = "Search"` to it and leave no text child. There is nothing to clear, so TalkBack reads only the description and the role.

TalkBack announces "Search, button, double tap to activate".

Do:
```kotlin
IconButton(onClick = { }) {
    Icon(Icons.Default.Search, contentDescription = "Search")
}
```

**Visible text replaced**

Put `Modifier.clearAndSetSemantics { contentDescription = "Close" }` on the text inside the button. It clears the text's own name and sets the new one, so that TalkBack announces only the new name and the button's role.

TalkBack announces "Close, button, double tap to activate". The "X" is not read.

Do:
```kotlin
IconButton(onClick = { }) {
    Text("X", Modifier.clearAndSetSemantics { contentDescription = "Close" })
}
```

Do not add the modifier to the button itself, because it also clears the button's role and its tap action. TalkBack then stops announcing "double tap to activate". Heard on 20 November 2026, on a "Search" button built this way: TalkBack announced "Search, button" and nothing more.

Don't:
```kotlin
IconButton(
    onClick = { },
    modifier = Modifier.clearAndSetSemantics { contentDescription = "Close"; role = Role.Button }
) {
    Text("X")
}
```

Also, avoid setting `contentDescription` through the ordinary `semantics` modifier on a button with text inside it. It adds the description to the text rather than replacing it, so both are read. Heard on 22 November 2026: TalkBack announced "Close, capital x, button, double tap to activate".

Don't:
```kotlin
IconButton(
    onClick = { },
    modifier = Modifier.semantics { contentDescription = "Close" }
) {
    Text("X")
}
```

Docs:
- [Jetpack Compose: Icon](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)
- [Jetpack Compose: Image](https://developer.android.com/reference/kotlin/androidx/compose/foundation/package-summary)
- [Jetpack Compose: contentDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)
- [Jetpack Compose: clearAndSetSemantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

### React Native

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web.

Add `aria-label`, or `accessibilityLabel`, to the element. It becomes the iOS label and the Android content description.

**An icon with no text**

VoiceOver announces "Search, button". TalkBack announces "Search, button, double tap to activate".

Do:
```tsx
<Pressable role="button" aria-label="Search" onPress={search}>
  <SearchIcon />
</Pressable>
```

**Visible text replaced**

VoiceOver announces "Close, button". TalkBack announces "Close, button, double tap to activate". Neither reads the "X".

Do:
```tsx
<Pressable role="button" aria-label="Close" onPress={close}>
  <Text>X</Text>
</Pressable>
```

Docs:
- [React Native: aria-label](https://reactnative.dev/docs/accessibility#aria-label)
- [React Native: accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

### Flutter

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web.

Wrap the element in `Semantics(label: ...)`. It becomes the iOS label and the Android content description. Wrap what is inside it in `ExcludeSemantics`, so that the label is the only name the element has.

**An icon with no text**

VoiceOver announces "Search, button". TalkBack announces "Search, button, double tap to activate".

Do:
```dart
Semantics(
  label: 'Search',
  button: true,
  child: GestureDetector(
    onTap: search,
    child: const ExcludeSemantics(child: Icon(Icons.search)),
  ),
)
```

**Visible text replaced**

VoiceOver announces "Close, button". TalkBack announces "Close, button, double tap to activate". Neither reads the "X".

Do:
```dart
Semantics(
  label: 'Close',
  button: true,
  child: GestureDetector(
    onTap: close,
    child: const ExcludeSemantics(child: Text('X')),
  ),
)
```

**Labels read in an American accent**

On a Pixel set to British English, TalkBack read the label "Search" in an American accent, and its own words, "button, double tap to activate", in the phone's British voice. This was heard on 20 November 2026, and happens on every screen of the test app. Like a new Flutter app, the test app does not list the languages it supports, so Flutter treats it as American English. TalkBack reads each element in the language it is given, so the app's labels and TalkBack's own words can come out in different accents. Listing the app's languages, with their region, is the likely fix.

Docs:
- [Flutter: Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)
- [Flutter: SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)
- [Flutter: ExcludeSemantics](https://api.flutter.dev/flutter/widgets/ExcludeSemantics-class.html)
- [Why TalkBack keeps switching accents](https://www.craigabbott.co.uk/blog/2026/why-talkback-keeps-switching-accents/)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](tests.md), and what was announced in each place is in its results file.

The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Web, macOS, Safari, VoiceOver | [results/web.md](results/web.md) | 22 Nov 2026 |
| iOS, SwiftUI, VoiceOver | [results/swiftui.md](results/swiftui.md) | 22 Nov 2026 |
| iOS, UIKit, VoiceOver | [results/uikit.md](results/uikit.md) | 22 Nov 2026 |
| iOS, React Native, VoiceOver | [results/react-native-ios.md](results/react-native-ios.md) | 22 Nov 2026 |
| iOS, Flutter, VoiceOver | [results/flutter-ios.md](results/flutter-ios.md) | 22 Nov 2026 |
| Android, Jetpack Compose, TalkBack | [results/compose.md](results/compose.md) | 22 Nov 2026 |
| Android, Android Views, TalkBack | [results/views.md](results/views.md) | 22 Nov 2026 |
| Android, React Native, TalkBack | [results/react-native-android.md](results/react-native-android.md) | 22 Nov 2026 |
| Android, Flutter, TalkBack | [results/flutter-android.md](results/flutter-android.md) | 22 Nov 2026 |

Source: [Appt accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label).

Back to [all attributes](../README.md).
