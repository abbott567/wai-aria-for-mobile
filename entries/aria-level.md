# `aria-level` (with `role="heading"`)

**On the web:** The level of a heading, so headings read as a hierarchy.

A web screen reader said: "heading level 2 Delivery"

**In short:** Heading levels. Headings everywhere, levels nowhere audible.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Add the header trait.** Add the `.header` trait. VoiceOver reads "Delivery, heading" and lets users jump between headings. No level is spoken or available.

Docs: [UIAccessibilityTraits.header](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/header)

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Add the header trait.** Add `.accessibilityAddTraits(.isHeader)`. If rotor levels matter, add `.accessibilityHeading(.h2)` as well, not instead: on iOS 26 the level modifier alone was not announced as a heading.

Docs: [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isHeader](https://developer.apple.com/documentation/swiftui/accessibilitytraits/isheader), [accessibilityHeading](https://developer.apple.com/documentation/swiftui/view/accessibilityheading(_:))

What the user hears with VoiceOver: "Returns, Heading, with no level"

### Android

#### Android Views

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Mark it a heading.** Call `ViewCompat.setAccessibilityHeading(view, true)`. TalkBack reads "heading"; Android has no levels.

Docs: [ViewCompat.setAccessibilityHeading](https://developer.android.com/reference/androidx/core/view/ViewCompat#setAccessibilityHeading(android.view.View,boolean))

#### Jetpack Compose

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Mark it a heading.** Add `Modifier.semantics { heading() }` to the `Text`. Use `semantics`, not `clearAndSetSemantics`, which would drop the text.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Delivery, heading, with no level"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Heading role.** Set `role="heading"` or `accessibilityRole="header"`.

Docs: [role](https://reactnative.dev/docs/accessibility#role), [accessibilityRole](https://reactnative.dev/docs/accessibility#accessibilityrole)

### Flutter

#### Flutter

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Mark it a header.** Pass `header: true` to `Semantics` (or `headingLevel:`); both become a plain heading on mobile.

Docs: [SemanticsProperties.header](https://api.flutter.dev/flutter/semantics/SemanticsProperties/header.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html), [SemanticsProperties.headingLevel](https://api.flutter.dev/flutter/semantics/SemanticsProperties/headingLevel.html)

## Why

The web says "heading level 2 Delivery". Every platform marks a heading, but no mobile screen reader speaks a level. SwiftUI's level modifier feeds the rotor only; on iOS 26 it did not even make VoiceOver say heading on its own, where the header trait did. Android has no levels at all.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | Partial | **Partial** |

## Screen reader output

Verbatim from the saved runs, section 17 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 17. aria-level
A heading at level 2 made from a div.
heading level 2 Delivery
end of 17. aria-level region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
17. aria-level, Heading.
accessibility Heading(.h2).,. then the plain is Header trait
A11y probe, Heading.
Delivery
Returns, Heading.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
17. aria-level. Heading
Compose: heading(), no level. Views: setAccessibilityHeading
Delivery. Heading
Returns (Views heading). Heading
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery" with no heading word at all for `.accessibilityHeading(.h2)` on its own; "Returns, Heading." for `.isHeader`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Returns (Views heading), heading"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Delivery, heading"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "heading level 2 Delivery"

---

Sources and index: [Appt screen-headers](https://github.com/appt-org/accessibility-code-examples/tree/main/screen-headers), [States and properties](../states-and-properties.md)
