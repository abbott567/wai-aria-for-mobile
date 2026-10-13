# `aria-busy`

**On the web:** Marks a region as loading so a screen reader can wait or say busy.

A web screen reader said: "Loading results region busy"

**In short:** A busy region. Nothing native; say it in the text.

## What to ask for

### iOS

- **UIKit: Only by a workaround.** Say it in the text and announce when loading ends. The `.updatesFrequently` trait only makes VoiceOver re-read a focused element. API: none; `.updatesFrequently` trait or an announcement.
- **SwiftUI: Only by a workaround.** As UIKit: visible text, then an announcement when the content arrives. API: none; `.updatesFrequently` trait or an announcement.

What the user hears with VoiceOver: "Loading results"

### Android

- **Android Views: Only by a workaround.** Visible text, or a polite live region that reads "Loading" then the result. API: none.
- **Jetpack Compose: Only by a workaround.** A `Text` with `liveRegion = Polite` whose content changes from loading to loaded. API: none.

What the user hears with TalkBack: "Loading results"

### React Native

- **React Native: Yes, with a difference.** `accessibilityState={{ busy }}` is spoken as "busy" on iOS only; pair it with visible text. API: `aria-busy` / `accessibilityState={{ busy }}`; on iOS RN appends "busy" to the value string.

### Flutter

- **Flutter: Only by a workaround.** Visible text; the loading-spinner role reaches only the web. API: none; `SemanticsRole.loadingSpinner` exists but neither mobile bridge reads it.

## Why

The web says "Loading results website region busy". iOS read "Loading results" with the updates-frequently trait adding nothing audible; Android read the text alone. React Native's state is appended to the iOS value as "busy". The only reliable signal is the visible text or an announcement.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Weak | Weak | Partial | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 11 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 11. aria-busy
A region marked busy while it loads.
Results website region busy region
Loading results website region busy
end of Results website region busy region
end of 11. aria-busy region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
11. aria-busy, Heading.
No API; updates Frequently trait as the nearest thing
Loading results
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
11. aria-busy. Heading
No API on either
Loading results
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Loading results"; the `.updatesFrequently` trait added nothing audible
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Loading results", nothing more
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Loading results website region busy"

---

Sources and index: [States and properties](../states-and-properties.md)
