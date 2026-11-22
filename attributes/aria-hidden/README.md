# `aria-hidden`

## Why

Decoration, such as an icon beside text that already says the same thing, is noise to someone using a screen reader. Hiding it means they hear the content once, and do not land on something that tells them nothing.

## Overview

**On the web:** Removes an element, and everything inside it, from what a screen reader can reach.

**On mobile:** Behaviour can be replicated exactly on every framework.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [Exact](#uikit) | [Exact](#swiftui) | [Exact](#android-views) | [Exact](#jetpack-compose) | [Exact](#react-native) | [Exact](#flutter) |

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-hidden), which gives three values. The descriptions are the specification's own words.

| Value | What it means |
| --- | --- |
| `true` | "The element is hidden from the accessibility API." |
| `false` | "The element is exposed to the accessibility API as if it was rendered." |
| `undefined` (the default) | "The element's hidden state is determined by the user agent based on whether it is rendered." |

The specification adds two things.

1. `aria-hidden="false"` "is known to work inconsistently in browsers".

2. Authors who hide visible content must make sure the same meaning and function is still given to assistive technology another way.

## Test examples

The test examples for `aria-hidden` have not been agreed yet. This is what the test apps show today:

1. **A hidden star**: A decorative star beside the text "Featured item". Only "Featured item" should be announced, and the star should not be reachable by touch.

That covers the value `true` only. The UIKit app also shows a second way, which hides a container and everything in it. No app shows `false` or the default.

## Developer guidance

Each option below is guidance on how to implement similar behaviours to `aria-hidden` on each mobile framework. Every "Do" example is the code in the test app for that framework. What a screen reader announces is quoted from the [test results](#test-results).

### iOS

#### UIKit

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Set `isAccessibilityElement = false` on the decorative view. To hide a container and everything inside it, set `accessibilityElementsHidden = true` on the container.

**Hide one view**

VoiceOver announces "Featured item". Touching the star announces nothing.

Do:
```swift
let star = UIImageView(image: UIImage(systemName: "star.fill"))
star.isAccessibilityElement = false
```

**Hide a subtree**

VoiceOver announces "Featured item". Touching the star, or the word "New" beside it, announces nothing.

Do:
```swift
let badge = UIStackView(arrangedSubviews: [star, newLabel])
badge.accessibilityElementsHidden = true
```

Docs:
- [UIKit: isAccessibilityElement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/isaccessibilityelement)
- [UIKit: accessibilityElementsHidden](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityelementshidden)

#### SwiftUI

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Add `.accessibilityHidden(true)` to the decorative view.

**A hidden star**

VoiceOver announces "Featured item". Touching the star announces "Featured item" again: SwiftUI treats the star and the text as one element, and the star itself is never announced.

Do:
```swift
HStack {
    Image(systemName: "star.fill")
        .accessibilityHidden(true)
    Text("Featured item")
}
```

Docs: [SwiftUI: accessibilityHidden](https://developer.apple.com/documentation/swiftui/view/accessibilityhidden(_:))

### Android

#### Android Views

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Set `importantForAccessibility` to `no` on the decorative view.

**A hidden star**

TalkBack announces "Featured item". Touching the star announces nothing.

Do:
```kotlin
TextView(context).apply {
    text = "★"
    importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
}
```

Docs: [Android Views: View.setImportantForAccessibility](https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int))

#### Jetpack Compose

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Add `Modifier.semantics { hideFromAccessibility() }` to the decorative composable. This replaced the older `invisibleToUser()`.

**A hidden star**

TalkBack announces "Featured item". Touching the star announces nothing.

Do:
```kotlin
Row {
    Text("★", Modifier.semantics { hideFromAccessibility() })
    Text(" Featured item")
}
```

Docs: [Jetpack Compose: semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

### React Native

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Add `aria-hidden` to the decorative element.

**A hidden star**

VoiceOver and TalkBack both announce "Featured item". Touching the star announces nothing on either phone.

Do:
```tsx
<Text aria-hidden>★</Text>
<Text>Featured item</Text>
```

Docs: [React Native: aria-hidden](https://reactnative.dev/docs/accessibility#aria-hidden)

### Flutter

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Wrap the decoration in `ExcludeSemantics`.

**A hidden star**

VoiceOver and TalkBack both announce "Featured item". Touching the star announces nothing on either phone.

Do:
```dart
Row(
  children: [
    ExcludeSemantics(child: Text('★')),
    Text(' Featured item'),
  ],
)
```

Docs: [Flutter: ExcludeSemantics](https://api.flutter.dev/flutter/widgets/ExcludeSemantics-class.html)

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

Source: [Appt accessibility-focusable](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-focusable).

Back to [all attributes](../README.md).
