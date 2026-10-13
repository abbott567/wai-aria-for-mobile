# `group` / `region`

**On the web:** A named group of related controls, or a named region of the page.

A web screen reader said: "Delivery options group, on entry"

**In short:** Grouping. A named container on iOS, a merged element everywhere, no group word on Android.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Named group that keeps its children.** Set `accessibilityContainerType = .semanticGroup` and an `accessibilityLabel` on the container. VoiceOver reads the name once on entering the group, then each child as usual.

Docs: [accessibilityContainerType](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitycontainertype), [accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

**Merge into one element.** Only when the children are one unit of meaning, set `shouldGroupAccessibilityChildren = true` or make the container the element; the children are then no longer reachable.

Docs: [shouldGroupAccessibilityChildren](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/shouldgroupaccessibilitychildren)

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Named group that keeps its children.** Add `.accessibilityElement(children: .contain)` and `.accessibilityLabel("Delivery options")` to the container. VoiceOver reads the name on entry, then each child.

Docs: [accessibilityElement](https://developer.apple.com/documentation/swiftui/view/accessibilityelement(children:)), [accessibilityLabel](https://developer.apple.com/documentation/swiftui/view/accessibilitylabel(_:))

**Merge into one element.** Only when the children are one unit, use `.accessibilityElement(children: .combine)`. Never over a text field: it becomes unreachable.

Docs: [accessibilityElement](https://developer.apple.com/documentation/swiftui/view/accessibilityelement(children:))

What the user hears with VoiceOver: "Delivery options, Standard, Button, the name spoken once on entry"

### Android

#### Android Views

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Name the group, and accept it is not announced.** Give the `ViewGroup` a `contentDescription`; TalkBack reads the children as usual and never speaks the group name. To merge the children into one element, also set `screenReaderFocusable = true`.

Docs: [ViewGroup](https://developer.android.com/reference/android/view/ViewGroup), [View.setContentDescription](https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)), [View.setScreenReaderFocusable](https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean))

**Region.** For a major region, `ViewCompat.setAccessibilityPaneTitle(view, "Basket summary")` is announced once when the pane appears, not on focus.

Docs: [ViewCompat.setAccessibilityPaneTitle](https://developer.android.com/reference/androidx/core/view/ViewCompat#setAccessibilityPaneTitle(android.view.View,java.lang.CharSequence))

#### Jetpack Compose

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Keep the children together.** Add `Modifier.semantics { isTraversalGroup = true }` to the container so TalkBack reads the children in order; it does not announce a group name.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

**Merge into one element.** Use `Modifier.semantics(mergeDescendants = true) {}` only when the children are one unit.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

**Region.** `Modifier.semantics { paneTitle = "Basket summary" }` is announced once when the pane appears, not on focus.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Standard, button, with nothing about the group"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Merge with a label.** Set `accessible={true}` and an `accessibilityLabel` on the container to merge the children; `role="group"` is silent on iOS.

Docs: [accessible](https://reactnative.dev/docs/accessibility#accessible), [accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel), [role](https://reactnative.dev/docs/accessibility#role)

### Flutter

#### Flutter

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Merge or group.** Use `MergeSemantics` to merge the children into one element; a `container: true` boundary with a label announces nothing on its own.

Docs: [MergeSemantics](https://api.flutter.dev/flutter/widgets/MergeSemantics-class.html), [Semantics.container](https://api.flutter.dev/flutter/widgets/Semantics/container.html)

## Why

The web says "Delivery options group" on entry. iOS spoke the container's name once on entering it, for both SwiftUI's contain and UIKit's semantic group: "Delivery options, Standard, Button". Android never mentioned the group, in Views or Compose. Merging children into one element works everywhere but loses the children; on SwiftUI it hid a text field entirely. Regions have no equivalent beyond a pane title, which was not announced on focus.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | Partial | **Partial** |

## Screen reader output

Verbatim from the saved runs, section 41 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 41. group and region
Delivery options group
Standard button
Express button
end of Delivery options group
Basket summary region
Two items, £2.70
end of Basket summary region
end of 41. group and region region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
41. group slash region, Heading
contain keeps children; combine merges them
Delivery options, Standard, Button
Express, Button
Basket summary
.semantic Group UlKit: accessibility Container Type equals
Delivery options, Standard, Button
Express, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
41. group / region. Heading
Compose: isTraversalGroup keeps children; mergeDescendants merges; paneTitle for a region. Views: ViewGroup contentDescription
(hint) Double-tap to activate.
Standard. Button
(hint) Double-tap to activate.
Express. Button
Two items, . £2.70
Two items,
£2.70
Region with paneTitle
(hint) Double-tap to activate.
STANDARD. Button
(hint) Double-tap to activate.
EXPRESS. Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery options, Standard, Button" then "Express, Button" for `accessibilityContainerType = .semanticGroup` with a label
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Combined name" and nothing more for a label and `TextField` under `.accessibilityElement(children: .combine)` in a `List`; the field could not be reached
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery options, Standard, Button" then "Express, Button" for `.contain` plus a label, the group name spoken once on entry; "Basket summary" alone for `.combine` with a label, the children's text replaced
- **Android Views:** Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Standard, button" and "Express, button" inside a `ViewGroup` with `contentDescription` "Delivery options"; the group was never mentioned
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Standard, button", "Express, button" inside a row with `isTraversalGroup` and a `contentDescription`, the group name never spoken; "Two items, . £2.70" as one element for `mergeDescendants`; "Region with paneTitle" with the title unspoken on focus
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Delivery options group", "Standard button", "Express button", "end of Delivery options group"; the region's text "Two items, £2.70"

---

Sources and index: [Appt accessibility-group](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-group), [Roles](../roles.md)
