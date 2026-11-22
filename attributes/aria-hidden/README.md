# `aria-hidden`

**On the web:** Removes decoration from the screen reader entirely.

A web screen reader said: "Featured item, with the star skipped"

**In short:** Hiding decoration from the screen reader. Exact everywhere.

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

The specification warns that `aria-hidden="false"` "is known to work inconsistently in browsers". It also says that authors who hide visible content must make sure the same meaning and function is still given to assistive technology another way.

**Still to do:** agree the examples every app must show so that each of these values is covered, and check the apps against that list.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Hide one view.** Set `isAccessibilityElement = false` on the decorative view so VoiceOver skips it.

Docs: [isAccessibilityElement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/isaccessibilityelement)

**Hide a subtree.** Set `accessibilityElementsHidden = true` on the container to hide everything inside it.

Docs: [accessibilityElementsHidden](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityelementshidden)

#### SwiftUI

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Hide the view.** Add `.accessibilityHidden(true)` to the decorative view. VoiceOver skips it and reads the next element.

Docs: [accessibilityHidden](https://developer.apple.com/documentation/swiftui/view/accessibilityhidden(_:))

What the user hears with VoiceOver: "Featured item, with the star skipped"

### Android

#### Android Views

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Mark it not important.** Set `importantForAccessibility` to `no` on the view (`noHideDescendants` for a whole subtree). TalkBack skips it.

Docs: [View.setImportantForAccessibility](https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int))

#### Jetpack Compose

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Hide the node.** Add `Modifier.semantics { hideFromAccessibility() }` to the composable. This replaced the older `invisibleToUser()`.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

**Decorative image.** Pass `contentDescription = null` to the `Image` or `Icon`; it is then skipped.

Docs: [contentDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Image](https://developer.android.com/reference/kotlin/androidx/compose/foundation/package-summary), [Icon](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

What the user hears with TalkBack: "Featured item, with the star skipped"

### React Native

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Hide it.** Add `aria-hidden` to the element. It becomes `accessibilityElementsHidden` on iOS and `importantForAccessibility="no"` on Android.

Docs: [aria-hidden](https://reactnative.dev/docs/accessibility#aria-hidden), [accessibilityElementsHidden](https://reactnative.dev/docs/accessibility#accessibilityelementshidden-ios), [importantForAccessibility](https://reactnative.dev/docs/accessibility#importantforaccessibility-android)

### Flutter

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Exclude it.** Wrap the decoration in `ExcludeSemantics`, or set `excludeSemantics: true` on its `Semantics`.

Docs: [ExcludeSemantics](https://api.flutter.dev/flutter/widgets/ExcludeSemantics-class.html), [Semantics.excludeSemantics](https://api.flutter.dev/flutter/widgets/Semantics/excludeSemantics.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## Why

Every platform skipped the hidden star and read the visible text alone: "Featured item" on the web, iOS and Android. The UIKit image with `isAccessibilityElement = false` was not focusable at all. The only history here is naming: Compose renamed `invisibleToUser()` to `hideFromAccessibility()`, and Appt's samples use the new name.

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

Earlier listening notes and the machine's recordings for this attribute are in the archive, on its [old evidence page](../../archive/before-reset/dist/evidence/aria-hidden.md). They have not been checked against these tests.

Source: [Appt accessibility-focusable](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-focusable).

Back to [all attributes](../README.md).
