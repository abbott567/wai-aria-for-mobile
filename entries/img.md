# `img`

**On the web:** An image with a text description, or marked decorative.

A web screen reader said: "A red bicycle leaning on a wall image"

**In short:** An image. Exact everywhere.

## What to ask for

### iOS

- **UIKit: Yes, and it sounds the same.** Use `UIImageView` with a label; set `isAccessibilityElement = false` on decoration. API: `.image` trait; `UIImageView` sets it.
- **SwiftUI: Yes, and it sounds the same.** Use `Image` with `.accessibilityLabel()`; `.accessibilityHidden(true)` on decoration. API: `Image`; `.accessibilityAddTraits(.isImage)`.

What the user hears with VoiceOver: "A red bicycle leaning on a wall, Image"

### Android

- **Android Views: Yes, and it sounds the same.** Use `ImageView` with a content description; `importantForAccessibility = no` on decoration. API: `className = ImageView::class.java.name`.
- **Jetpack Compose: Yes, and it sounds the same.** Use `Image(contentDescription = ...)`; pass null for decoration. API: `Image(contentDescription = ...)` or `semantics { role = Role.Image }`.

What the user hears with TalkBack: "A red bicycle leaning on a wall, image"

### React Native

- **React Native: Yes, and it sounds the same.** Use `role="img"` or `accessibilityRole="image"` with a label; omit both on decoration. API: `role="img"` / `accessibilityRole="image"`.

### Flutter

- **Flutter: Yes, and it sounds the same.** Set `image: true` with a `label:`; `ExcludeSemantics` for decoration. API: `Semantics(image: true)`; iOS `.image`, Android `ImageView` class.

## Why

Every platform said the description and "image", and skipped the decorative one.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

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
33. img, Heading.
A red bicycle leaning on a wall, , Image
Decorative dot before this text
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
33. img. Heading
A red bicycle leaning on a wall. Image
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "A red bicycle leaning on a wall, , Image"; the decorative dot was silent
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "A red bicycle leaning on a wall, image" for `Role.Image`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "A red bicycle leaning on a wall image"; the decorative image was silent

---

Sources and index: [Appt accessibility-role](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-role), [Roles](../roles.md)
