# `img`

An image. Exact everywhere.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## What the tests show

Every platform said the description and "image", and skipped the decorative one.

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
33. img, Heading.
A red bicycle leaning on a wall, , Image
Decorative dot before this text
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
33. img. Heading
A red bicycle leaning on a wall. Image
```

## UIKit

**Rating: Exact.** Use `UIImageView` with a label; set `isAccessibilityElement = false` on decoration.

API: `.image` trait; `UIImageView` sets it (state)

## SwiftUI

**Rating: Exact.** Use `Image` with `.accessibilityLabel()`; `.accessibilityHidden(true)` on decoration.

API: `Image`; `.accessibilityAddTraits(.isImage)` (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "A red bicycle leaning on a wall, , Image"; the decorative dot was silent

## Android Views

**Rating: Exact.** Use `ImageView` with a content description; `importantForAccessibility = no` on decoration.

API: `className = ImageView::class.java.name` (state)

## Jetpack Compose

**Rating: Exact.** Use `Image(contentDescription = ...)`; pass null for decoration.

API: `Image(contentDescription = ...)` or `semantics { role = Role.Image }` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "A red bicycle leaning on a wall, image" for `Role.Image`

## React Native

**Rating: Exact.** Use `role="img"` or `accessibilityRole="image"` with a label; omit both on decoration.

API: `role="img"` / `accessibilityRole="image"` (state)

## Flutter

**Rating: Exact.** Set `image: true` with a `label:`; `ExcludeSemantics` for decoration.

API: `Semantics(image: true)`; iOS `.image`, Android `ImageView` class (state)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "A red bicycle leaning on a wall image"; the decorative image was silent

---

Sources and index: [Appt accessibility-role](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-role), [Roles](../roles.md)
