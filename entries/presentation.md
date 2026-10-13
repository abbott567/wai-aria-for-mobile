# `presentation` / `none`

**On the web:** Removes an element's role while keeping its content.

A web screen reader said: "Text after a presentational image, the image skipped"

**In short:** Removing a role. Hide the element instead.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Hide the element.** Set `isAccessibilityElement = false`. Children that matter must then be their own elements, since native has no role-only removal.

Docs: [isAccessibilityElement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/isaccessibilityelement)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Hide the element, or ignore the container's semantics.** Add `.accessibilityHidden(true)` to hide it, or `.accessibilityElement(children: .ignore)` to drop a container's own semantics while keeping the children.

Docs: [accessibilityHidden](https://developer.apple.com/documentation/swiftui/view/accessibilityhidden(_:)), [accessibilityElement](https://developer.apple.com/documentation/swiftui/view/accessibilityelement(children:))

What the user hears with VoiceOver: "Text after a presentational image"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Mark it not important.** Set `importantForAccessibility = no`.

Docs: [View.setImportantForAccessibility](https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Clear the container's semantics.** Add `Modifier.clearAndSetSemantics {}` to drop a container's own semantics while keeping its children.

Docs: [clearAndSetSemantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Text after a presentational image"

### React Native

#### React Native

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**None role.** Set `role="none"` (or `accessible={false}`).

Docs: [role](https://reactnative.dev/docs/accessibility#role), [accessible](https://reactnative.dev/docs/accessibility#accessible)

### Flutter

#### Flutter

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Exclude it.** Wrap it in `ExcludeSemantics`, or use `BlockSemantics` for an overlay.

Docs: [ExcludeSemantics](https://api.flutter.dev/flutter/widgets/ExcludeSemantics-class.html), [BlockSemantics](https://api.flutter.dev/flutter/widgets/BlockSemantics-class.html)

## Why

The web read the presentational list as plain text. Native has no role-only removal: hiding the element is the tool, and the probe's hidden image was skipped on every platform. The difference from the web is that hidden content is gone entirely, so children must stay reachable another way.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## Screen reader output

Verbatim from the saved runs, section 44 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 44. presentation and none
Not announced as a list
 Text after a presentational image
end of 44. presentation and none region
end of main
content information
End of reference page.
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
44. presentation slash none, Heading
accessibility Hidden, and children: .ignore
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
44. presentation / none. Heading
clearAndSetSemantics {} drops a node's own semantics
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Text after a presentational image"; the hidden image was silent
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Text after a presentational image"; the glyph under `clearAndSetSemantics {}` was silent
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Not announced as a list", "Text after a presentational image"

---

Sources and index: [Appt accessibility-focusable](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-focusable), [Roles](../roles.md)
