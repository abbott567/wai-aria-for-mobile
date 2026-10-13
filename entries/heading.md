# `heading`

**On the web:** A heading, used to navigate the page by structure.

A web screen reader said: "heading level 3 Your basket"

**In short:** A heading. Exact everywhere, without levels.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Add the header trait.** Add the `.header` trait. VoiceOver reads "Your basket, heading".

Docs: [UIAccessibilityTraits.header](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/header)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Add the header trait.** Add `.accessibilityAddTraits(.isHeader)`.

Docs: [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isHeader](https://developer.apple.com/documentation/swiftui/accessibilitytraits/isheader)

What the user hears with VoiceOver: "Your basket, Heading"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Mark it a heading.** Call `ViewCompat.setAccessibilityHeading(view, true)`.

Docs: [ViewCompat.setAccessibilityHeading](https://developer.android.com/reference/androidx/core/view/ViewCompat#setAccessibilityHeading(android.view.View,boolean))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Mark it a heading.** Add `Modifier.semantics { heading() }`.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Your basket, heading"

### React Native

#### React Native

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Heading role.** Set `role="heading"` or `accessibilityRole="header"`.

Docs: [role](https://reactnative.dev/docs/accessibility#role), [accessibilityRole](https://reactnative.dev/docs/accessibility#accessibilityrole)

### Flutter

#### Flutter

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set header.** Pass `header: true` to `Semantics`.

Docs: [SemanticsProperties.header](https://api.flutter.dev/flutter/semantics/SemanticsProperties/header.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## Why

The web says "heading level 3 Your basket". Every platform said "heading" and no level. See the heading level entry for the SwiftUI level modifier, which on its own did not make a heading.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## Screen reader output

Verbatim from the saved runs, section 32 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 32. heading
heading level 3 Your basket
end of 32. heading region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
32. heading, Heading.
Your basket, Heading.
Your basket (UlKit), Heading
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
32. heading. Heading
Your basket. Heading
Your basket (Views). Heading
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Your basket (UIKit), Heading"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Your basket, Heading."
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "Your basket (Views), heading"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Your basket, heading"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "heading level 3 Your basket"

---

Sources and index: [Appt screen-headers](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-headers), [Roles](../roles.md)
