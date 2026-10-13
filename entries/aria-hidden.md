# `aria-hidden`

**On the web:** Removes decoration from the screen reader entirely.

A web screen reader said: "Featured item, with the star skipped"

**In short:** Hiding decoration from the screen reader. Exact everywhere.

## What to ask for

### iOS

- **UIKit: Yes, and it sounds the same.** Set `isAccessibilityElement = false` on one view, or `accessibilityElementsHidden = true` on a container to hide a subtree. API: `isAccessibilityElement = false` for one element, `accessibilityElementsHidden = true` for a subtree.
- **SwiftUI: Yes, and it sounds the same.** Use `.accessibilityHidden(true)`. API: `.accessibilityHidden(true)`.

What the user hears with VoiceOver: "Featured item, with the star skipped"

### Android

- **Android Views: Yes, and it sounds the same.** Set `importantForAccessibility` to `no`, or `noHideDescendants` for a subtree. API: `importantForAccessibility = no` / `noHideDescendants`.
- **Jetpack Compose: Yes, and it sounds the same.** Use `semantics { hideFromAccessibility() }`, or give an `Image` a null `contentDescription`. API: `semantics { hideFromAccessibility() }`; `contentDescription = null` on an `Image`.

What the user hears with TalkBack: "Featured item, with the star skipped"

### React Native

- **React Native: Yes, and it sounds the same.** Use `aria-hidden`; it maps to `accessibilityElementsHidden` on iOS and `importantForAccessibility` on Android. API: `aria-hidden`; `accessibilityElementsHidden` on iOS, `importantForAccessibility` on Android.

### Flutter

- **Flutter: Yes, and it sounds the same.** Wrap the decoration in `ExcludeSemantics`, or set `excludeSemantics: true` on `Semantics`. API: `ExcludeSemantics` widget or `Semantics(excludeSemantics: true)`; `hidden` flag.

## Why

Every platform skipped the hidden star and read the visible text alone: "Featured item" on the web, iOS and Android. The UIKit image with `isAccessibilityElement = false` was not focusable at all. The only history here is naming: Compose renamed `invisibleToUser()` to `hideFromAccessibility()`, and Appt's samples use the new name.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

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
