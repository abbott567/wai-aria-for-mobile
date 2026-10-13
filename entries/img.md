# `img`

**On the web:** An image with a text description, or marked decorative.

A web screen reader said: "A red bicycle leaning on a wall image"

**In short:** An image. Exact everywhere.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Image with a label.** Use `UIImageView` with an `accessibilityLabel`; VoiceOver reads the description and "image". For decoration set `isAccessibilityElement = false`.

Docs: [UIImageView](https://developer.apple.com/documentation/uikit/uiimageview), [accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel), [isAccessibilityElement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/isaccessibilityelement)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Image with a label.** Use `Image` with `.accessibilityLabel(...)`; add `.accessibilityHidden(true)` to decoration.

Docs: [Image](https://developer.apple.com/documentation/swiftui/image), [accessibilityLabel](https://developer.apple.com/documentation/swiftui/view/accessibilitylabel(_:)), [accessibilityHidden](https://developer.apple.com/documentation/swiftui/view/accessibilityhidden(_:))

What the user hears with VoiceOver: "A red bicycle leaning on a wall, Image"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Image with a content description.** Use `ImageView` with a `contentDescription`; set `importantForAccessibility = no` on decoration.

Docs: [ImageView](https://developer.android.com/reference/android/widget/ImageView), [View.setContentDescription](https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)), [View.setImportantForAccessibility](https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Image with a content description.** Pass `contentDescription` to `Image`; pass null for decoration.

Docs: [contentDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Image](https://developer.android.com/reference/kotlin/androidx/compose/foundation/package-summary)

What the user hears with TalkBack: "A red bicycle leaning on a wall, image"

### React Native

#### React Native

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Image role with a label.** Set `role="img"` (or `accessibilityRole="image"`) with an `accessibilityLabel`; omit both on decoration.

Docs: [role](https://reactnative.dev/docs/accessibility#role), [accessibilityRole](https://reactnative.dev/docs/accessibility#accessibilityrole), [accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

### Flutter

#### Flutter

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set image with a label.** Pass `image: true` and `label:` to `Semantics`; wrap decoration in `ExcludeSemantics`.

Docs: [SemanticsProperties.image](https://api.flutter.dev/flutter/semantics/SemanticsProperties/image.html), [SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html), [ExcludeSemantics](https://api.flutter.dev/flutter/widgets/ExcludeSemantics-class.html)

## Why

Every platform said the description and "image", and skipped the decorative one.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## Screen reader output

Verbatim from the saved runs, section 33 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 33. img
A red bicycle leaning on a wall image
 Decorative dot before this text
end of 33. img region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
33. img, Heading
A red bicycle leaning on a wall, , Image
Decorative dot before this text
A red bicycle leaning on a wall (UlKit), , Image
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
33. img. Heading
A red bicycle leaning on a wall. Image
A red bicycle leaning on a wall (Views). Image
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "A red bicycle leaning on a wall (UIKit), , Image"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "A red bicycle leaning on a wall, , Image"; the decorative dot was silent
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "A red bicycle leaning on a wall (Views), image" for an `ImageView`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "A red bicycle leaning on a wall, image" for `Role.Image`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "A red bicycle leaning on a wall image"; the decorative image was silent

---

Sources and index: [Appt accessibility-role](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-role), [Roles](../roles.md)
