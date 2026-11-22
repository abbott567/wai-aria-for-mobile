# `aria-label`

**On the web:** Gives an element a name that replaces its content. A screen reader says the name and the role.

A web screen reader said: "Search button"

**In short:** A name that replaces the content. Exact everywhere, with one Compose trap.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- |
| [Exact](#uikit) | [Exact](#swiftui) | [Exact](#android-views) | [Exact](#jetpack-compose) | [Exact](#react-native) | [Exact](#flutter) |

## Values

Taken from the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#aria-label).

| Value | What it means |
| --- | --- |
| A string | The text that names the element. There is no default and no fixed list of values |

The specification adds two things. If the label text is already visible on the screen, authors should name the element from it with `aria-labelledby` and not repeat it in `aria-label`. And where an element has both, `aria-labelledby` wins.

**Still to do:** agree the examples every app must show so that each of these values is covered, and check the apps against that list.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set the label.** Give this element an `accessibilityLabel` that names it, for example "Search" for an icon-only button. VoiceOver will read the label and the role, "Search, button", and nothing else.

Docs: [accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

#### SwiftUI

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set the label.** Add `.accessibilityLabel("Search")` to this view. VoiceOver reads the label and the role, "Search, button", in place of whatever the view would otherwise be called.

Docs: [accessibilityLabel](https://developer.apple.com/documentation/swiftui/view/accessibilitylabel(_:))

What the user hears with VoiceOver: "Search, Button"

### Android

#### Android Views

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set the content description.** Set `contentDescription` on this view to the name, for example "Search". On a text view it replaces the text, which is what aria-label does on the web; TalkBack reads "Search, button".

Docs: [View.setContentDescription](https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence))

#### Jetpack Compose

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Replace the name.** Put `Modifier.clearAndSetSemantics { contentDescription = "Search" }` on the content inside the button, such as its glyph, so TalkBack reads only the name and role. Keep it off the button itself, where it also clears the button's role and its tap action, and TalkBack stops saying "double tap to activate". Setting `contentDescription` through the ordinary `semantics` modifier on a node with text children adds the description to the text rather than replacing it, so an icon button with a text glyph reads the glyph as well.

Docs: [clearAndSetSemantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

**Icon with a description.** If the control is an `Icon` or `Image`, pass `contentDescription = "Search"` to it and leave no text child. TalkBack then reads only the description and the role, "Search, button", with nothing to clear.

Docs: [Icon](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [Image](https://developer.android.com/reference/kotlin/androidx/compose/foundation/package-summary), [contentDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Search, button"

### React Native

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set the label.** Add `aria-label="Search"` (or `accessibilityLabel`) to the element. It becomes the iOS label and the Android content description.

Docs: [aria-label](https://reactnative.dev/docs/accessibility#aria-label), [accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

### Flutter

**Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set the label.** Wrap the widget in `Semantics(label: "Search")`. It becomes the iOS label and the Android content description.

Docs: [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html), [SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)

## Why

Every platform has a property that names an element, and every screen reader spoke the name and role and nothing else: "Search, Button" on iOS, "Search button" on the web, and the same on Android once the right Compose call was used. The trap is Compose: a content description set through the ordinary semantics modifier is added to the children's text rather than replacing it, so the Pixel read "Search, magnifying glass, button" for an icon button whose icon was an emoji. The clearing form of the modifier gave "Search, button". It has a trap of its own: placed on the button itself it also wipes the button's tap action, and TalkBack no longer said "double tap to activate", so it belongs on the content inside the button.

## Tested by hand

Every result below is a person's own test with a real screen reader. The tests are in [tests.md](tests.md).

| Where | What was said | Tested |
| --- | --- | --- |
| Web example, Safari on the Mac | [results/web.md](results/web.md) | 20 Nov 2026 |
| ARIA SwiftUI, iPhone | [results/swiftui.md](results/swiftui.md) | 19 Nov 2026 |
| ARIA UIKit, iPhone | [results/uikit.md](results/uikit.md) | 20 Nov 2026 |
| ARIA RN, iPhone | [results/react-native-ios.md](results/react-native-ios.md) | 21 Nov 2026 |
| ARIA Flutter, iPhone | [results/flutter-ios.md](results/flutter-ios.md) | 20 Nov 2026 |
| ARIA Compose, Pixel | [results/compose.md](results/compose.md) | 20 Nov 2026 |
| ARIA Views, Pixel | [results/views.md](results/views.md) | 20 Nov 2026 |
| ARIA RN, Pixel | [results/react-native-android.md](results/react-native-android.md) | 20 Nov 2026 |
| ARIA Flutter, Pixel | [results/flutter-android.md](results/flutter-android.md) | 20 Nov 2026 |

Earlier listening notes and the machine's recordings for this attribute are in the archive, on its [old evidence page](../../archive/before-reset/dist/evidence/aria-label.md). They have not been checked against these tests.

Source: [Appt accessibility-label](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-label).

Back to [all attributes](../README.md).
