# `aria-hidden`

## Why

Decorative or redundant elements can create noise for screen reader users. For example, an icon beside written text which already explains what the icon represents. Hiding decorative or repetitive information improves the user experience for non-sighted users.

## Overview

**On the web:** Removes an element, and all of its children from the accessibility tree, so nothing is announced.

**On mobile:** Behaviour can be replicated exactly on every framework. However, Jetpack Compose needs a different implementation depending on whether you want to just hide one element or to also include it's children.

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

The specification adds three things.

1. An element is hidden if it, or any of the elements it sits inside, has `aria-hidden` set to `true`.

2. `aria-hidden="false"` "is known to work inconsistently in browsers".

3. Authors who hide visible content "MUST ensure that identical or equivalent meaning and functionality is exposed to assistive technologies".

[ARIA in HTML](https://www.w3.org/TR/html-aria/#docconformance-attr) adds one more: authors may use `aria-hidden` on any element "with the exception of focusable elements and the body element".

## Test examples

Every test app has an example for the values `true`, `false` and not set. Each one sits beside the text "Featured item". Every star apart from the one in example 6 has the name "Star", so it would be read if nothing hid it.

1. **Hidden image** (`aria-hidden="true"`): A star, which is hidden. Only "Featured item" should be announced.

2. **Hidden text** (`aria-hidden="true"`): The word "New", which is hidden. Only "Featured item" should be announced.

3. **Hidden with everything inside it** (`aria-hidden="true"`, on a group): A star and the word "New", hidden together. Only "Featured item" should be announced.

4. **Set to not hidden** (`aria-hidden="false"`): A star, set to not hidden. It should be announced the same as in example 5.

5. **Not set** (the default): A star, with nothing set.

6. **Not set, with no name** (the default): A star with no name and nothing set, like an image with no `alt` on the web. Whether it is read shows whether a decorative image needs hiding at all.

Every app also shows a mistake, under the caption "Don't: hide a control": a "Save" button that is hidden, so that what goes wrong can be heard. The Jetpack Compose app shows one more, under "Don't: hide a group with hideFromAccessibility".

## Developer guidance

Each option below is guidance on how to implement similar behaviours to `aria-hidden` on each mobile framework. Every "Do" example is the code in the test app for that framework. What a screen reader announces is quoted from the [test results](#test-results).

### iOS

#### UIKit

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Set `accessibilityElementsHidden` on the element. It hides the element and everything inside it. An image (`UIImageView`) is not read at all unless it is made an accessibility element, so every star here is one, with a name.

**Hidden image**

VoiceOver announces "Featured item". Touching the star announces nothing.

Do:
```swift
let star = UIImageView(image: UIImage(systemName: "star.fill"))
star.isAccessibilityElement = true
star.accessibilityLabel = "Star"
star.accessibilityElementsHidden = true
```

**Hidden text**

VoiceOver announces "Featured item". Touching "New" announces nothing.

Do:
```swift
let new = UILabel()
new.text = "New"
new.accessibilityElementsHidden = true
```

**Hidden with everything inside it**

VoiceOver announces "Featured item". Touching the star or "New" announces nothing.

Do:
```swift
let badge = UIStackView(arrangedSubviews: [star, new])
badge.accessibilityElementsHidden = true
```

**Set to not hidden**

VoiceOver announces "Star, image", then "Featured item". Touching the star announces "Star, image".

Do:
```swift
let star = UIImageView(image: UIImage(systemName: "star.fill"))
star.isAccessibilityElement = true
star.accessibilityLabel = "Star"
star.accessibilityElementsHidden = false
```

**Not set**

VoiceOver announces "Star, image", then "Featured item", the same as when set to not hidden. Touching the star announces "Star, image".

If an image is truly decorative, do not make it an accessibility element with an `accessibilityLabel` without hiding it. It is then read, as heard above.

Don't:
```swift
let star = UIImageView(image: UIImage(systemName: "star.fill"))
star.isAccessibilityElement = true
star.accessibilityLabel = "Star"
```

**Not set, with no name**

A star with no name and nothing set. VoiceOver announces only "Featured item", and touching the star announces nothing. An image in UIKit is silent until it is made an accessibility element, so a decorative image needs nothing doing to it.

Do:
```swift
let star = UIImageView(image: UIImage(systemName: "star.fill"))
```

**Don't: hide a control**

Do not hide a control, as VoiceOver cannot reach it at all, so all of its functionality is lost for VoiceOver users. When tested in November 2026, VoiceOver announced only "Featured item", and touching the "Save" button announced nothing.

Don't:
```swift
let save = UIButton(type: .system)
save.setTitle("Save", for: .normal)
save.accessibilityElementsHidden = true
```

Docs:
- [UIKit: accessibilityElementsHidden](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityelementshidden)
- [UIKit: isAccessibilityElement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/isaccessibilityelement)

#### SwiftUI

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Add `.accessibilityHidden()` to the element, with an arg of `true` or `false`.

**Hidden image**

VoiceOver announces "Featured item". Touching the star announces "Featured item" too, as VoiceOver focuses the whole element. The star itself is never announced.

Do:
```swift
Image(systemName: "star.fill")
    .accessibilityLabel("Star")
    .accessibilityHidden(true)
```

**Hidden text**

VoiceOver announces "Featured item". Touching "New" announces "Featured item" too, as VoiceOver focuses the whole element. The text which reads "New" is never announced.

Do:
```swift
Text("New")
    .accessibilityHidden(true)
```

**Hidden with everything inside it**

VoiceOver announces "Featured item". Touching the star announces "Featured item" too, as VoiceOver focuses the whole element. The star itself is never announced.

Do:
```swift
HStack {
    Image(systemName: "star.fill")
        .accessibilityLabel("Star")
    Text("New")
}
.accessibilityHidden(true)
```

**Set to not hidden**

VoiceOver announces "Star, image", then "Featured item". Touching the star announces "Star, image" as VoiceOver focuses it as its own element.

Do:
```swift
Image(systemName: "star.fill")
    .accessibilityLabel("Star")
    .accessibilityHidden(false)
```

**Not set**

VoiceOver announces "Star, image", then "Featured item", the same as when set to not hidden. Touching the star announces nothing: it can be reached by swiping, but not by touch. Setting `.accessibilityHidden(false)`, as in "Set to not hidden", made the star reachable by touch as well.

Do:
```swift
Image(systemName: "star.fill")
    .accessibilityLabel("Star")
```

**Not set, with no name**

A star with no name and nothing set. VoiceOver announces "Favourite, image", then "Featured item". SwiftUI reads an icon with no name, using a name of its own for the icon, so a decorative image needs hiding, as on the web. Touching the star announced nothing.

Do not leave a decorative image like this. Hide it, as in "Hidden image".

Don't:
```swift
Image(systemName: "star.fill")
```

**Don't: hide a control**

Do not hide a control, as VoiceOver cannot reach it at all, and all of its functionality is lost for VoiceOver users. When tested in November 2026, VoiceOver announced only "Featured item", and the "Save" button could not be reached by swiping or by touch.

Don't:
```swift
Button("Save") { }
    .accessibilityHidden(true)
```

Docs: [SwiftUI: accessibilityHidden](https://developer.apple.com/documentation/swiftui/view/accessibilityhidden(_:))

### Android

#### Android Views

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Set `importantForAccessibility` on the element. `IMPORTANT_FOR_ACCESSIBILITY_NO` hides the element itself. `IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS` also hides everything inside it.

**Hidden image**

TalkBack announces "Featured item". Touching the star announces nothing.

Do:
```kotlin
ImageView(context).apply {
    setImageResource(android.R.drawable.star_big_on)
    contentDescription = "Star"
    importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
}
```

**Hidden text**

TalkBack announces "Featured item". Touching "New" announces nothing.

Do:
```kotlin
TextView(context).apply {
    text = "New"
    importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
}
```

**Hidden with everything inside it**

TalkBack announces "Featured item". Touching the star or "New" announces nothing.

Do:
```kotlin
LinearLayout(context).apply {
    addView(star)
    addView(new)
    importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
}
```

**Set to not hidden**

TalkBack announces "Star, image", then "Featured item". Touching the star announces "Star, image".

Do:
```kotlin
star.importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_YES
```

**Not set**

TalkBack announces "Star, image", then "Featured item", the same as when set to not hidden. Touching the star announces "Star, image".

Do:
```kotlin
ImageView(context).apply {
    setImageResource(android.R.drawable.star_big_on)
    contentDescription = "Star"
}
```

**Not set, with no name**

A star with no name and nothing set. TalkBack announces only "Featured item", and touching the star announces nothing, so a decorative image with no `contentDescription` needs nothing doing to it.

Do:
```kotlin
ImageView(context).apply {
    setImageResource(android.R.drawable.star_big_on)
}
```

**Don't: hide a control**

Do not hide a control, as TalkBack cannot reach it at all, so all of its functionality is lost for TalkBack users. When tested in November 2026, TalkBack announced only "Featured item", and touching the "Save" button announced nothing.

Don't:
```kotlin
Button(context).apply {
    text = "Save"
    importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
}
```

Docs: [Android Views: View.setImportantForAccessibility](https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int))

#### Jetpack Compose

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web. It takes two modifiers: `hideFromAccessibility()` hides one element, and an empty `clearAndSetSemantics { }` hides a group and everything inside it.

Add `Modifier.semantics { hideFromAccessibility() }` to the element. This replaced the older `invisibleToUser()`. There is no setting for "not hidden", leaving the modifier off is the only way to expose it.

**Hidden image**

TalkBack announces "Featured item". Touching the star announces nothing.

Do:
```kotlin
Icon(
    Icons.Filled.Star,
    contentDescription = "Star",
    modifier = Modifier.semantics { hideFromAccessibility() }
)
```

**Hidden text**

TalkBack announces "Featured item". Touching "New" announces nothing.

Do:
```kotlin
Text("New", Modifier.semantics { hideFromAccessibility() })
```

**Hidden with everything inside it**

`hideFromAccessibility()` hides only the element it is on, so for a group, use an empty `clearAndSetSemantics { }`. It wipes everything inside the group.

TalkBack announces "Featured item". Touching the star or "New" announces nothing.

Do:
```kotlin
Row(Modifier.clearAndSetSemantics { }) {
    Icon(Icons.Filled.Star, contentDescription = "Star")
    Text(" New")
}
```

**Set to not hidden** and **Not set**

Both are the same code. TalkBack announces "Star, image", then "Featured item". Touching the star announces "Star, image".

Do:
```kotlin
Icon(Icons.Filled.Star, contentDescription = "Star")
```

**Not set, with no name**

A star with no name and nothing set. TalkBack announces only "Featured item", and touching the star announces nothing, so a decorative icon with no description needs nothing doing to it.

Compose asks for a description on every icon. `null` gives it none.

Do:
```kotlin
Icon(Icons.Filled.Star, contentDescription = null)
```

**Don't: hide a control**

Do not hide a control. In Compose it is only partly hidden, because `hideFromAccessibility()` does not hide the text inside the button. When tested in November 2026, swiping skipped the "Save" button, but touching it announced "Save", with no sign that it is a button.

Don't:
```kotlin
Button(
    onClick = { },
    modifier = Modifier.semantics { hideFromAccessibility() }
) {
    Text("Save")
}
```

**Don't: hide a group with hideFromAccessibility**

Do not rely on `hideFromAccessibility()` to hide what is inside an element. It hides that element only. When tested in November 2026, TalkBack announced "Star, image", then "New", then "Featured item", and touching the star or "New" announced them too.

Don't:
```kotlin
Row(Modifier.semantics { hideFromAccessibility() }) {
    Icon(Icons.Filled.Star, contentDescription = "Star")
    Text(" New")
}
```

Docs:
- [Jetpack Compose: semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)
- [Jetpack Compose: clearAndSetSemantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

### React Native

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Add `aria-hidden` to the element, with `true` or `false`. React Native has no icons of its own, so the star is an image with `alt` text.

**Hidden image**

VoiceOver and TalkBack both announce "Featured item". Touching the star announces nothing on either phone.

Do:
```tsx
<Image source={star} alt="Star" aria-hidden />
```

**Hidden text**

VoiceOver and TalkBack both announce "Featured item". Touching "New" announces nothing on either phone.

Do:
```tsx
<Text aria-hidden>New</Text>
```

**Hidden with everything inside it**

VoiceOver and TalkBack both announce "Featured item". Touching the star or "New" announces nothing on either phone.

Do:
```tsx
<View aria-hidden>
  <Image source={star} alt="Star" />
  <Text>New</Text>
</View>
```

**Set to not hidden**

TalkBack announces "Star, image", then "Featured item". VoiceOver announces "Star", without "image", then "Featured item". Touching the star announces the same as swiping to it, on both phones.

Do:
```tsx
<Image source={star} alt="Star" aria-hidden={false} />
```

**Not set**

TalkBack announces "Star, image", then "Featured item", and VoiceOver "Star", then "Featured item": on both phones, the same as when set to not hidden. Touching the star announces the same as swiping to it.

Do:
```tsx
<Image source={star} alt="Star" />
```

**Not set, with no name**

A star with no name and nothing set. VoiceOver and TalkBack both announce only "Featured item", and touching the star announces nothing, so a decorative image with no `alt` needs nothing doing to it on either phone.

Do:
```tsx
<Image source={star} />
```

**Don't: hide a control**

Do not hide a control, as neither screen reader can reach it at all, so all of its functionality is lost for screen reader users. When tested in November 2026, VoiceOver and TalkBack both announced only "Featured item", and touching the "Save" button announced nothing.

Don't:
```tsx
<Pressable role="button" aria-hidden onPress={save}>
  <Text>Save</Text>
</Pressable>
```

Docs:
- [React Native: aria-hidden](https://reactnative.dev/docs/accessibility#aria-hidden)
- [React Native: Image alt](https://reactnative.dev/docs/image#alt)

### Flutter

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Wrap the element in `ExcludeSemantics`. It hides the element and everything inside it. `excluding: false` sets it to not hidden.

**Hidden image**

VoiceOver and TalkBack both announce "Featured item". Touching the star announces nothing on either phone.

Do:
```dart
const ExcludeSemantics(
  child: Icon(Icons.star, semanticLabel: 'Star'),
)
```

**Hidden text**

VoiceOver and TalkBack both announce "Featured item". Touching "New" announces nothing on either phone.

Do:
```dart
const ExcludeSemantics(
  child: Text('New'),
)
```

**Hidden with everything inside it**

VoiceOver and TalkBack both announce "Featured item". Touching the star or "New" announces nothing on either phone.

Do:
```dart
const ExcludeSemantics(
  child: Row(
    children: [
      Icon(Icons.star, semanticLabel: 'Star'),
      Text(' New'),
    ],
  ),
)
```

**Set to not hidden**

VoiceOver and TalkBack both announce "Star", then "Featured item". Touching the star announces "Star". On both phones the star is read by its name only, without "image".

Do:
```dart
const ExcludeSemantics(
  excluding: false,
  child: Icon(Icons.star, semanticLabel: 'Star'),
)
```

**Not set**

VoiceOver and TalkBack both announce "Star", then "Featured item", the same as when set to not hidden. Touching the star announces "Star".

Do:
```dart
const Icon(Icons.star, semanticLabel: 'Star')
```

**Not set, with no name**

A star with no name and nothing set. VoiceOver and TalkBack both announce only "Featured item", and touching the star announces nothing, so a decorative icon needs nothing doing to it on either phone.

Do:
```dart
const Icon(Icons.star)
```

**Don't: hide a control**

Do not hide a control, as neither screen reader can reach it at all, so all of its functionality is lost for screen reader users. When tested in November 2026, VoiceOver and TalkBack both announced only "Featured item", and touching the "Save" button announced nothing.

Don't:
```dart
ExcludeSemantics(
  child: ElevatedButton(
    onPressed: save,
    child: const Text('Save'),
  ),
)
```

Docs: [Flutter: ExcludeSemantics](https://api.flutter.dev/flutter/widgets/ExcludeSemantics-class.html)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](tests.md), and what was announced in each place is in its results file.

The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Web, macOS, Safari, VoiceOver | [results/web.md](results/web.md) | 23 Nov 2026 |
| iOS, SwiftUI, VoiceOver | [results/swiftui.md](results/swiftui.md) | 23 Nov 2026 |
| iOS, UIKit, VoiceOver | [results/uikit.md](results/uikit.md) | 23 Nov 2026 |
| iOS, React Native, VoiceOver | [results/react-native-ios.md](results/react-native-ios.md) | 23 Nov 2026 |
| iOS, Flutter, VoiceOver | [results/flutter-ios.md](results/flutter-ios.md) | 23 Nov 2026 |
| Android, Jetpack Compose, TalkBack | [results/compose.md](results/compose.md) | 23 Nov 2026 |
| Android, Android Views, TalkBack | [results/views.md](results/views.md) | 23 Nov 2026 |
| Android, React Native, TalkBack | [results/react-native-android.md](results/react-native-android.md) | 23 Nov 2026 |
| Android, Flutter, TalkBack | [results/flutter-android.md](results/flutter-android.md) | 23 Nov 2026 |

The results from 21 November 2026, for the hidden star the apps showed then, are in the repository's history.

Source: [Appt accessibility-focusable](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-focusable).

Back to [all attributes](../README.md).
