# `link`

**On the web:** A control that navigates somewhere.

A web screen reader said: "link delivery policy"

**In short:** A link. Exact on iOS and React Native; inline only on Android.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use the link trait.** Add the `.link` trait to a standalone link. VoiceOver reads "Delivery policy, link". For links inside text use a `UITextView` with data detectors.

Docs: [UIAccessibilityTraits.link](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/link), [UITextView](https://developer.apple.com/documentation/uikit/uitextview)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use Link.** Use `Link`; VoiceOver reads it as "button, link". For a link inside text, a markdown link in `Text` becomes its own element read as "link".

Docs: [Link](https://developer.apple.com/documentation/swiftui/link), [Text](https://developer.apple.com/documentation/swiftui/text)

**Custom element.** Add `.accessibilityAddTraits(.isLink)` to a custom tappable element.

Docs: [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isLink](https://developer.apple.com/documentation/swiftui/accessibilitytraits/islink)

What the user hears with VoiceOver: "Delivery policy, Button, Link"

### Android

#### Android Views

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Inline links with URLSpan.** For a link inside text use a `URLSpan` in a `TextView`; TalkBack offers "double-tap to open link".

Docs: [URLSpan](https://developer.android.com/reference/android/text/style/URLSpan), [TextView](https://developer.android.com/reference/android/widget/TextView)

**Standalone link.** There is no link role for a standalone view. Call `setRoleDescription("Link")` on the node through a delegate, or make the label say where it goes.

Docs: [AccessibilityNodeInfoCompat.setRoleDescription](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setRoleDescription(java.lang.CharSequence))

#### Jetpack Compose

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Inline links with LinkAnnotation.** For a link inside text use `LinkAnnotation.Url` in an `AnnotatedString`; TalkBack offers "double-tap to open link" but speaks no link role.

Docs: [LinkAnnotation](https://developer.android.com/reference/kotlin/androidx/compose/ui/text/LinkAnnotation), [AnnotatedString](https://developer.android.com/reference/kotlin/androidx/compose/ui/text/AnnotatedString)

**Standalone link.** There is no link role in Compose. Use a `Button` whose label says where it goes, for example "Delivery policy", and accept it is read as a button.

Docs: [Button](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

What the user hears with TalkBack: "Delivery policy, link (Views, with a role description); Read the delivery policy with a double-tap-to-open-link hint (inline)"

### React Native

#### React Native

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Link role.** Set `role="link"` (or `accessibilityRole="link"`).

Docs: [role](https://reactnative.dev/docs/accessibility#role), [accessibilityRole](https://reactnative.dev/docs/accessibility#accessibilityrole)

### Flutter

#### Flutter

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Set link with a URL.** Pass `link: true` and `linkUrl:` to `Semantics`; iOS gets the link trait and Android a URL span.

Docs: [SemanticsProperties.link](https://api.flutter.dev/flutter/semantics/SemanticsProperties/link.html), [SemanticsProperties.linkUrl](https://api.flutter.dev/flutter/semantics/SemanticsProperties/linkUrl.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## Why

The web says "link delivery policy". A SwiftUI `Link` was read with both traits, "Delivery policy, Button, Link", and a markdown link inside text became its own element. Android has no link role for a standalone view at all: inline links in text, whether a Compose link annotation or a Views URL span, were read as plain text with the hint "Double-tap to open link" carrying the meaning, and no role word.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Partial | Weak | Exact | Partial | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 23 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 23. link
Read the 
link delivery policy
.
end of 23. link region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
23. link, Heading.
Delivery policy, Button, Link
Read the, delivery policy, Link, •
Delivery policy (UIKit), Link
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
23. link. Heading
(hint) Double-tap to open link. Actions available; use Tap with three fingers to view.
Read the delivery policy.
22. button. Heading
(hint) Double-tap to activate.
Save. Button
(hint) Double-tap to activate.
Save (custom). Button
(hint) Double-tap to activate.
SAVE (VIEWS). Button
(hint) Double-tap to activate.
Delivery policy. Button
(hint) Double-tap to open link. Actions available; use Tap with three fingers to view.
Read the delivery policy (Views).
(hint) Double-tap to activate.
DELIVERY POLICY (VIEWS). Link
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Delivery policy (UIKit), Link" for the `.link` trait
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery policy, Button, Link" for a `Link` view, both traits spoken; "Read the, delivery policy, Link, ." for a markdown link in `Text`, the link being its own element
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Read the delivery policy (Views)." with the hint "Double-tap to open link" for a `URLSpan`
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "Delivery policy (Views), link" for a button with `setRoleDescription("Link")`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Read the delivery policy." with the hint "Double-tap to open link" for a `LinkAnnotation.Url`; no link role is spoken, the hint carries it
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "Delivery policy, button" for a standalone `Button`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Read the", "link delivery policy", "."

---

Sources and index: [Appt accessibility-link](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-link), [Roles](../roles.md)
