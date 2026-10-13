# `link`

**On the web:** A control that navigates somewhere.

A web screen reader said: "link delivery policy"

**In short:** A link. Exact on iOS and React Native; inline only on Android.

## What to ask for

### iOS

- **UIKit: Yes, and it sounds the same.** Use the `.link` trait on a standalone link, or a `UITextView` with data detectors for links inside text. API: `.link` trait; `UITextView` with `dataDetectorTypes` exposes inline links.
- **SwiftUI: Yes, and it sounds the same.** Use `Link`, or add `.isLink` to a custom element. Expect VoiceOver to say "Button, Link" for `Link`. API: `Link`; `.accessibilityAddTraits(.isLink)`; the `link` attribute on an `AttributedString` for inline links.

What the user hears with VoiceOver: "Delivery policy, Button, Link"

### Android

- **Android Views: Yes, with a difference.** For inline links use a `URLSpan` in a `TextView`; for a standalone link there is no role, so set a role description of "Link" or say it in the text. API: none as a class; `setRoleDescription("Link")` or `URLSpan` in a `TextView` for inline links.
- **Jetpack Compose: Only by a workaround.** For inline links use `LinkAnnotation.Url` in an `AnnotatedString`. For a standalone link nothing exists; the hint is the only cue, so consider a button whose label says where it goes. API: none in `Role`; `LinkAnnotation.Url` in an `AnnotatedString` for inline links (compose-ui 1.7.0+).

What the user hears with TalkBack: "Read the delivery policy, with the hint Double-tap to open link"

### React Native

- **React Native: Yes, and it sounds the same.** Use `role="link"` or `accessibilityRole="link"`. API: `role="link"` / `accessibilityRole="link"`.

### Flutter

- **Flutter: Yes, with a difference.** Set `link: true` with `linkUrl:`; iOS gets the link trait, Android a URL span. API: `Semantics(link: true, linkUrl:)`; iOS `.link`; Android a `URLSpan` when `linkUrl` is set.

## Why

The web says "link delivery policy". A SwiftUI `Link` was read with both traits, "Delivery policy, Button, Link", and a markdown link inside text became its own element. Android has no link role for a standalone view at all: inline links in text, whether a Compose link annotation or a Views URL span, were read as plain text with the hint "Double-tap to open link" carrying the meaning, and no role word.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Partial | Weak | Exact | Partial | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 23 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 23. link
Read the 
link delivery policy
.
end of 23. link region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
23. link, Heading.
Delivery policy, Button, Link
Read the, delivery policy, Link, .
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
23. link. Heading
Compose: LinkAnnotation inline only. Views: URLSpan inline only
22. button. Heading
(hint) Double-tap to activate.
Save. Button
(hint) Double-tap to activate.
Save (Box with Role.Button). Button
(hint) Double-tap to open link. Actions available; use Tap with three fingers to view.
Read the delivery policy.
(hint) Double-tap to open link. Actions available; use Tap with three fingers to view.
Read the delivery policy (Views).
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery policy, Button, Link" for a `Link` view, both traits spoken; "Read the, delivery policy, Link, ." for a markdown link in `Text`, the link being its own element
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Read the delivery policy (Views)." with the hint "Double-tap to open link" for a `URLSpan`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Read the delivery policy." with the hint "Double-tap to open link" for a `LinkAnnotation.Url`; no link role is spoken, the hint carries it
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Read the", "link delivery policy", "."

---

Sources and index: [Appt accessibility-link](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-link), [Roles](../roles.md)
