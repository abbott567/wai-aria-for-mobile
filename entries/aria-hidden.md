# `aria-hidden`

Hiding decoration from the screen reader. Exact everywhere.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## What the tests show

Every platform skipped the hidden star and read the visible text alone: "Featured item" on the web, iOS and Android. The UIKit image with `isAccessibilityElement = false` was not focusable at all. The only history here is naming: Compose renamed `invisibleToUser()` to `hideFromAccessibility()`, and Appt's samples use the new name.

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

## UIKit

**Rating: Exact.** Set `isAccessibilityElement = false` on one view, or `accessibilityElementsHidden = true` on a container to hide a subtree.

API: `isAccessibilityElement = false` for one element, `accessibilityElementsHidden = true` for a subtree (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: nothing; the image view with `isAccessibilityElement = false` was not focusable and was skipped

## SwiftUI

**Rating: Exact.** Use `.accessibilityHidden(true)`.

API: `.accessibilityHidden(true)` (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Featured item"; the star with `accessibilityHidden(true)` was skipped

## Android Views

**Rating: Exact.** Set `importantForAccessibility` to `no`, or `noHideDescendants` for a subtree.

API: `importantForAccessibility = no` / `noHideDescendants` (state)

## Jetpack Compose

**Rating: Exact.** Use `semantics { hideFromAccessibility() }`, or give an `Image` a null `contentDescription`.

API: `semantics { hideFromAccessibility() }`; `contentDescription = null` on an `Image` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Featured item"; the star with `hideFromAccessibility()` was skipped

## React Native

**Rating: Exact.** Use `aria-hidden`; it maps to `accessibilityElementsHidden` on iOS and `importantForAccessibility` on Android.

API: `aria-hidden`; `accessibilityElementsHidden` on iOS, `importantForAccessibility` on Android (state)

## Flutter

**Rating: Exact.** Wrap the decoration in `ExcludeSemantics`, or set `excludeSemantics: true` on `Semantics`.

API: `ExcludeSemantics` widget or `Semantics(excludeSemantics: true)`; `hidden` flag (state)

## Web reference

- Safari on macOS with VoiceOver, 25 Sep 2026: "Featured item"; the star was skipped

---

Sources and index: [Appt accessibility-focusable](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-focusable), [States and properties](../states-and-properties.md)
