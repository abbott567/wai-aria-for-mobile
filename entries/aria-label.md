# `aria-label`

**On the web:** Gives an element a name that replaces its content. A screen reader says the name and the role.

A web screen reader said: "Search button"

**In short:** A name that replaces the content. Exact everywhere, with one Compose trap.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set the label.** Give this element an `accessibilityLabel` that names it, for example "Search" for an icon-only button. VoiceOver will read the label and the role, "Search, button", and nothing else.

Docs: [accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set the label.** Add `.accessibilityLabel("Search")` to this view. VoiceOver reads the label and the role, "Search, button", in place of whatever the view would otherwise be called.

Docs: [accessibilityLabel](https://developer.apple.com/documentation/swiftui/view/accessibilitylabel(_:))

What the user hears with VoiceOver: "Search, Button"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set the content description.** Set `contentDescription` on this view to the name, for example "Search". On a text view it replaces the text, which is what aria-label does on the web; TalkBack reads "Search, button".

Docs: [View.setContentDescription](https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Replace the name.** Use `Modifier.clearAndSetSemantics { contentDescription = "Search" }` on this composable so TalkBack reads only the name and role. Setting `contentDescription` through the ordinary `semantics` modifier on a node with text children adds the description to the text rather than replacing it, so an icon button with a text glyph reads the glyph as well.

Docs: [clearAndSetSemantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

**Icon with a description.** If the control is an `Icon` or `Image`, pass `contentDescription = "Search"` to it and leave no text child. TalkBack then reads only the description and the role, "Search, button", with nothing to clear.

Docs: [Icon](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [Image](https://developer.android.com/reference/kotlin/androidx/compose/foundation/package-summary), [contentDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Search, button"

### React Native

#### React Native

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set the label.** Add `aria-label="Search"` (or `accessibilityLabel`) to the element. It becomes the iOS label and the Android content description.

Docs: [aria-label](https://reactnative.dev/docs/accessibility#aria-label), [accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

### Flutter

#### Flutter

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set the label.** Wrap the widget in `Semantics(label: "Search")`. It becomes the iOS label and the Android content description.

Docs: [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html), [SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)

## Why

Every platform has a property that names an element, and every screen reader spoke the name and role and nothing else: "Search, Button" on iOS, "Search button" on the web, and the same on Android once the right Compose call was used. The trap is Compose: a content description set through the ordinary semantics modifier is added to the children's text rather than replacing it, so the Pixel read "Search, magnifying glass, button" for an icon button whose icon was an emoji. The clearing form of the modifier gave "Search, button".

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## Screen reader output

Verbatim from the saved runs, section 1 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 1. aria-label
A button whose only content is an icon, named by aria-label.
Search button
end of 1. aria-label region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
1. aria-label, Heading
Search, Button
Search (UlKit), Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
Search. Button
(hint) Double-tap to activate.
Search (Views). Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Search (UIKit), Button"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Search, button"
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "Search (Views), button" for an `ImageButton` with a `contentDescription`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 25 Sep 2026: "Search, magnifying glass, button" with `semantics { contentDescription }` on an icon button whose child text was the emoji; "Search, button" with `clearAndSetSemantics`
- **Web:** Safari on macOS with VoiceOver, 25 Sep 2026: "Search, button"

---

Sources and index: [Appt accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label), [States and properties](../states-and-properties.md)
