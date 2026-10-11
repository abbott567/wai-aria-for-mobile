# `group` / `region`

Grouping. A named container on iOS, a merged element everywhere, no group word on Android.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | Partial | **Partial** |

## What the tests show

The web says "Delivery options group" on entry. iOS spoke the container's name once on entering it, for both SwiftUI's contain and UIKit's semantic group: "Delivery options, Standard, Button". Android never mentioned the group, in Views or Compose. Merging children into one element works everywhere but loses the children; on SwiftUI it hid a text field entirely. Regions have no equivalent beyond a pane title, which was not announced on focus.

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

## UIKit

**Rating: Partial.** Use `accessibilityContainerType = .semanticGroup` with a label for a navigable group; merge with `shouldGroupAccessibilityChildren` only when the children are one unit.

API: `accessibilityContainerType = .semanticGroup` + `accessibilityLabel` on the container; or `shouldGroupAccessibilityChildren` (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery options, Standard, Button" then "Express, Button" for `accessibilityContainerType = .semanticGroup` with a label

## SwiftUI

**Rating: Partial.** Use `.accessibilityElement(children: .contain)` with a label for a navigable group. Use `.combine` only for children that are one unit, never over a text field.

API: `.accessibilityElement(children: .contain)` keeps children as separate elements, `.combine` merges them into one, and hides a `TextField` from VoiceOver entirely; add `.accessibilityLabel()` either way (state)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Combined name" and nothing more for a label and `TextField` under `.accessibilityElement(children: .combine)` in a `List`; the field could not be reached
- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Delivery options, Standard, Button" then "Express, Button" for `.contain` plus a label, the group name spoken once on entry; "Basket summary" alone for `.combine` with a label, the children's text replaced

## Android Views

**Rating: Partial.** Give the `ViewGroup` a content description and accept that TalkBack does not announce it; make it screen-reader focusable only to merge.

API: `setScreenReaderFocusable(true)` + `contentDescription` on the `ViewGroup` merges; a `ViewGroup` with a `contentDescription` announces nothing as focus enters its children (device test 25 Sep 2026); `setPaneTitle()` for a region is spoken once when the pane appears, not on entry (state)

Notes from listening:

- Android 15 emulator, TalkBack 15.0, 25 Sep 2026: "Standard, button" and "Express, button" inside a `ViewGroup` with `contentDescription` "Delivery options"; the group was never mentioned

## Jetpack Compose

**Rating: Partial.** Use `isTraversalGroup` to keep children together, `mergeDescendants` to merge them. Neither announces a group name.

API: `Modifier.semantics { isTraversalGroup = true }` keeps children together without merging; `semantics(mergeDescendants = true) {}` merges; `paneTitle` for a region (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Standard, button", "Express, button" inside a row with `isTraversalGroup` and a `contentDescription`, the group name never spoken; "Two items, . £2.70" as one element for `mergeDescendants`; "Region with paneTitle" with the title unspoken on focus

## React Native

**Rating: Partial.** Use `accessible={true}` with a label to merge; `role="group"` is silent on iOS.

API: `accessible={true}` + `accessibilityLabel` to merge; `role="group"` and `"region"` accepted, no iOS trait (state)

## Flutter

**Rating: Partial.** Use `MergeSemantics` to merge; a `container: true` boundary with a label announces nothing on its own.

API: `MergeSemantics` merges children; `Semantics(container: true, label:)` adds a node boundary and a label without merging, but nothing announces it as a group; `SemanticsRole.region` reaches only the web (state)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Delivery options group", "Standard button", "Express button", "end of Delivery options group"; the region's text "Two items, £2.70"

---

Sources and index: [Appt accessibility-group](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-group), [Roles](../roles.md)
