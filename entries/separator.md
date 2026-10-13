# `separator`

**On the web:** A divider between sections.

A web screen reader said: "horizontal separator"

**In short:** A separator. Web only, and that is fine.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Keep it out of the tree.** Nothing to ask for. Make sure the divider has `isAccessibilityElement = false`.

Docs: [isAccessibilityElement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/isaccessibilityelement)

#### SwiftUI

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Nothing to ask for.** `Divider` is already hidden from VoiceOver.

Docs: [Divider](https://developer.apple.com/documentation/swiftui/divider)

What the user hears with VoiceOver: "nothing"

### Android

#### Android Views

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Keep it out of the tree.** Mark decorative dividers `importantForAccessibility = no`.

Docs: [View.setImportantForAccessibility](https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int))

#### Jetpack Compose

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Nothing to ask for.** `HorizontalDivider` has no semantics.

Docs: [HorizontalDivider](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

What the user hears with TalkBack: "nothing"

### React Native

#### React Native

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Nothing to ask for.** `role="separator"` is accepted and silent.

Docs: [role](https://reactnative.dev/docs/accessibility#role)

### Flutter

#### Flutter

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Nothing to ask for.** Dividers have no semantics.

## Why

The web says "horizontal separator". Every native divider was silent, which matches the usual intent of a visual rule.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| None | None | None | None | None | None | **None** |

## Screen reader output

Verbatim from the saved runs, section 43 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 43. separator
Before the rule
horizontal separator
After the rule
end of 43. separator region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
43. separator, Heading
Before the rule
After the rule
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
43. separator. Heading
Before the rule
After the rule
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Before the rule" then "After the rule"; the `Divider` was silent
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Before the rule" then "After the rule"; the `HorizontalDivider` was silent
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Before the rule", "horizontal separator", "After the rule"

---

Sources and index: [Roles](../roles.md)
