# `aria-roledescription`

**On the web:** Replaces the role word with a custom one, such as slide instead of region.

A web screen reader said: "Welcome slide"

**In short:** A custom role word. Android Views only.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put the word in the label.** Traits are a closed set, so add the word to the label or value, for example "Welcome, slide".

Docs: [accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

#### SwiftUI

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put the word in the label.** Add it to the label or value.

Docs: [accessibilityLabel](https://developer.apple.com/documentation/swiftui/view/accessibilitylabel(_:))

What the user hears with VoiceOver: "Welcome, slide, from the label"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set a role description.** Call `setRoleDescription("Slide")` on the node through an accessibility delegate. TalkBack reads "Welcome to the tour, slide".

Docs: [AccessibilityNodeInfoCompat.setRoleDescription](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setRoleDescription(java.lang.CharSequence))

#### Jetpack Compose

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put the word in the content description.** There is no role-description semantic; add the word to the content description.

Docs: [contentDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Welcome to the tour, Slide"

### React Native

#### React Native

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put the word in the label.** Both role props are closed sets; add it to the label.

Docs: [accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

### Flutter

#### Flutter

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put the word in the label.** Add it to the label.

Docs: [SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)

## Why

The web says "Welcome slide". Android Views' role description was spoken as a real role, "Welcome to the tour, Slide". Nothing else has one: the other platforms' role sets are closed, and the probe put the word in the label, which iOS read as "Welcome, slide".

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| None | None | Exact | None | None | None | **None** |

## Screen reader output

Verbatim from the saved runs, section 20 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 20. aria-roledescription
A region described as a slide.
Welcome slide
Welcome to the tour
end of Welcome slide
end of 20. aria-roledescription region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
20. aria-roledescription, Heading
Welcome to the tour, slide
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
20. aria-roledescription. Heading
Welcome to the tour, slide
Welcome to the tour (Views). Slide
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Welcome, slide", the word coming from the label
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Welcome to the tour (Views), Slide" for `setRoleDescription("Slide")`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "Welcome to the tour, slide" with the word in the content description
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Welcome slide" on entering the region, then "Welcome to the tour", "end of Welcome slide"

---

Sources and index: [States and properties](../states-and-properties.md)
