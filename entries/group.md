# `group` / `region`

**On the web:** A named group of related controls, or a named region of the page.

A web screen reader said: "Delivery options group, on entry"

**In short:** Grouping. A named container on iOS, a merged element everywhere, no group word on Android.

## What to ask for

### iOS

- **UIKit: Yes, with a difference.** Use `accessibilityContainerType = .semanticGroup` with a label for a navigable group; merge with `shouldGroupAccessibilityChildren` only when the children are one unit. API: `accessibilityContainerType = .semanticGroup` + `accessibilityLabel` on the container; or `shouldGroupAccessibilityChildren`.
- **SwiftUI: Yes, with a difference.** Use `.accessibilityElement(children: .contain)` with a label for a navigable group. Use `.combine` only for children that are one unit, never over a text field. API: `.accessibilityElement(children: .contain)` keeps children as separate elements, `.combine` merges them into one, and hides a `TextField` from VoiceOver entirely; add `.accessibilityLabel()` either way.

What the user hears with VoiceOver: "Delivery options, Standard, Button, the name spoken once on entry"

### Android

- **Android Views: Yes, with a difference.** Give the `ViewGroup` a content description and accept that TalkBack does not announce it; make it screen-reader focusable only to merge. API: `setScreenReaderFocusable(true)` + `contentDescription` on the `ViewGroup` merges; a `ViewGroup` with a `contentDescription` announces nothing as focus enters its children (device test 25 Sep 2026); `setPaneTitle()` for a region is spoken once when the pane appears, not on entry.
- **Jetpack Compose: Yes, with a difference.** Use `isTraversalGroup` to keep children together, `mergeDescendants` to merge them. Neither announces a group name. API: `Modifier.semantics { isTraversalGroup = true }` keeps children together without merging; `semantics(mergeDescendants = true) {}` merges; `paneTitle` for a region.

What the user hears with TalkBack: "Standard, button, with nothing about the group"

### React Native

- **React Native: Yes, with a difference.** Use `accessible={true}` with a label to merge; `role="group"` is silent on iOS. API: `accessible={true}` + `accessibilityLabel` to merge; `role="group"` and `"region"` accepted, no iOS trait.

### Flutter

- **Flutter: Yes, with a difference.** Use `MergeSemantics` to merge; a `container: true` boundary with a label announces nothing on its own. API: `MergeSemantics` merges children; `Semantics(container: true, label:)` adds a node boundary and a label without merging, but nothing announces it as a group; `SemanticsRole.region` reaches only the web.

## Why

The web says "Delivery options group" on entry. iOS spoke the container's name once on entering it, for both SwiftUI's contain and UIKit's semantic group: "Delivery options, Standard, Button". Android never mentioned the group, in Views or Compose. Merging children into one element works everywhere but loses the children; on SwiftUI it hid a text field entirely. Regions have no equivalent beyond a pane title, which was not announced on focus.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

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
