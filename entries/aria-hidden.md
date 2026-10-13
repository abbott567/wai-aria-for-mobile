# `aria-hidden`

**On the web:** Removes decoration from the screen reader entirely.

A web screen reader said: "Featured item, with the star skipped"

**In short:** Hiding decoration from the screen reader. Exact everywhere.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Hide one view.** Set `isAccessibilityElement = false` on the decorative view so VoiceOver skips it.

Docs: [isAccessibilityElement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/isaccessibilityelement)

**Hide a subtree.** Set `accessibilityElementsHidden = true` on the container to hide everything inside it.

Docs: [accessibilityElementsHidden](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityelementshidden)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Hide the view.** Add `.accessibilityHidden(true)` to the decorative view. VoiceOver skips it and reads the next element.

Docs: [accessibilityHidden](https://developer.apple.com/documentation/swiftui/view/accessibilityhidden(_:))

What the user hears with VoiceOver: "Featured item, with the star skipped"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Mark it not important.** Set `importantForAccessibility` to `no` on the view (`noHideDescendants` for a whole subtree). TalkBack skips it.

Docs: [View.setImportantForAccessibility](https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Hide the node.** Add `Modifier.semantics { hideFromAccessibility() }` to the composable. This replaced the older `invisibleToUser()`.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

**Decorative image.** Pass `contentDescription = null` to the `Image` or `Icon`; it is then skipped.

Docs: [contentDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Image](https://developer.android.com/reference/kotlin/androidx/compose/foundation/package-summary), [Icon](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

What the user hears with TalkBack: "Featured item, with the star skipped"

### React Native

#### React Native

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Hide it.** Add `aria-hidden` to the element. It becomes `accessibilityElementsHidden` on iOS and `importantForAccessibility="no"` on Android.

Docs: [aria-hidden](https://reactnative.dev/docs/accessibility#aria-hidden), [accessibilityElementsHidden](https://reactnative.dev/docs/accessibility#accessibilityelementshidden-ios), [importantForAccessibility](https://reactnative.dev/docs/accessibility#importantforaccessibility-android)

### Flutter

#### Flutter

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Exclude it.** Wrap the decoration in `ExcludeSemantics`, or set `excludeSemantics: true` on its `Semantics`.

Docs: [ExcludeSemantics](https://api.flutter.dev/flutter/widgets/ExcludeSemantics-class.html), [Semantics.excludeSemantics](https://api.flutter.dev/flutter/widgets/Semantics/excludeSemantics.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## Why

Every platform skipped the hidden star and read the visible text alone: "Featured item" on the web, iOS and Android. The UIKit image with `isAccessibilityElement = false` was not focusable at all. The only history here is naming: Compose renamed `invisibleToUser()` to `hideFromAccessibility()`, and Appt's samples use the new name.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## Screen reader output

Verbatim from the saved runs, section 4 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 4. aria-hidden
A decorative star that screen readers should skip, then visible text.
 Featured item
end of 4. aria-hidden region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
4. aria-hidden, Heading
Decorative star hidden, then visible text
Featured item
UlKit: is Accessibility Element equals false
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
4. aria-hidden. Heading
Compose: hideFromAccessibility(). Views: importantForAccessibility = no
1. aria-label. Heading
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: nothing; the image view with `isAccessibilityElement = false` was not focusable and was skipped
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Featured item"; the star with `accessibilityHidden(true)` was skipped
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Featured item"; the star with `hideFromAccessibility()` was skipped
- **Web:** Safari on macOS with VoiceOver, 25 Sep 2026: "Featured item"; the star was skipped

---

Sources and index: [Appt accessibility-focusable](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-focusable), [States and properties](../states-and-properties.md)
