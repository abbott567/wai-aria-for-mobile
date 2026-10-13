# `aria-describedby`

**On the web:** Attaches extra text to an element, read after its name and role: help text, a hint, or a note.

A web screen reader said: "Open report, opens in a new window, button"

**In short:** Extra text read after the name. Hints everywhere, custom content on iOS, and nothing clean on Android.

## What to ask for

### iOS

- **UIKit: Yes, with a difference.** Use `accessibilityHint` for help that describes the outcome of activating. For a description that must always be heard, implement `UIAccessibilityCustomContentProvider` with high importance. API: `accessibilityHint` (value); `AXCustomContent` through `accessibilityCustomContent` is the closer match.
- **SwiftUI: Yes, with a difference.** Use `.accessibilityHint()` for action help, or `.accessibilityCustomContent(_:_:importance: .high)` for text that must be spoken inline. API: `.accessibilityHint()` or `.accessibilityCustomContent(_:_:importance:)`.

What the user hears with VoiceOver: "Open report, Button, Opens in a new window"

### Android

- **Android Views: Only by a workaround.** Fold the description into the content description, or for a text field put it in the hint text. There is no described-by relationship. API: none; append to `contentDescription`.
- **Jetpack Compose: Only by a workaround.** Put the description in the `TextField` label or a visible `Text` with `mergeDescendants` so it reads as one element. Appending it to `contentDescription` on a button duplicates the button's own text. API: none; Appt's sample puts the hint in `semantics { contentDescription }`, which is read as part of the name, not after a pause.

What the user hears with TalkBack: "Open report, opens in a new window, Open report, button"

### React Native

- **React Native: Yes, with a difference.** Use `accessibilityHint`. It maps to the iOS hint; on Android it is appended to the description. API: `accessibilityHint`.

### Flutter

- **Flutter: Yes, with a difference.** Pass `hint:` to `Semantics`; iOS reads it as a hint, Android joins it after the label. Use `tooltip:` for text that should be part of the label on both. API: `Semantics(hint:)`; iOS `accessibilityHint`, Android joins value, label and hint with commas into the content description, in that order; `tooltip:` is appended to the iOS label and becomes `setTooltipText()` on Android.

## Why

The web read the description between the name and the role: "Open report, opens in a new window, button". iOS has two routes. A hint is read after the role and a pause, "Open report, Button, Opens in a new window", and users can switch hints off. Custom content with high importance is read inline before the role, "Open report, Note, Opens in a new window, Button", which is the closest match to the web. Android has neither. Appt's Compose workaround of appending the hint to the content description made TalkBack read the description and then the button's own text again: "Open report, opens in a new window, open report, button".

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Weak | Weak | Partial | Partial | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 3 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 3. aria-describedby
A button with a description read after its name.
Open report Opens in a new window button
Opens in a new window
end of 3. aria-describedby region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
3. aria-describedby, Heading
SwiftUl: accessibility Hint, then accessibility Custom Content
Open report (hint), Button, Opens in a new window
Open report (custom content), Note, Opens in a new window, Button
A11y probe, Heading.
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Open report, hint, button, opens in a new window" with `accessibilityHint`, the hint after the role and a pause; "Open report, custom content, note, opens in a new window, button" with `accessibilityCustomContent("Note", ..., importance: .high)`, inline before the role. The words "hint" and "custom content" were part of the buttons' own labels
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Open report, opens in a new window, open report, button, double tap to activate" for a button with the hint appended to `contentDescription`; the description was spoken, then the child text again
- **Web:** Safari on macOS with VoiceOver, 25 Sep 2026: "Open report, opens in a new window, button"

---

Sources and index: [Appt accessibility-hint](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-hint), [States and properties](../states-and-properties.md)
