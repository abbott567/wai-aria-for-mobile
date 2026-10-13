# `aria-posinset` / `aria-setsize`

**On the web:** An item's position in a set and the size of the set, such as 2 of 10.

A web screen reader said: "Apples 1 of 3"

**In short:** Position in a set. Android only.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put the position in the label.** VoiceOver does not announce position in custom lists. If it matters, add it to the label, for example "Apples, 1 of 3".

Docs: [accessibilityLabel](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitylabel)

#### SwiftUI

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put the position in the label.** Add it to the label where it matters, for example "Apples, 1 of 3".

Docs: [accessibilityLabel](https://developer.apple.com/documentation/swiftui/view/accessibilitylabel(_:))

What the user hears with VoiceOver: "Apples, 1 of 3, with the position written into the label"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set collection info.** Call `setCollectionInfo(CollectionInfoCompat.obtain(rows, 1, false))` on the container's node and `setCollectionItemInfo(...)` with the row index on each item. TalkBack reads "Apples, 1 of 3, in list, 3 items".

Docs: [AccessibilityNodeInfoCompat.setCollectionInfo](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setCollectionInfo(java.lang.Object)), [CollectionInfoCompat](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat.CollectionInfoCompat), [AccessibilityNodeInfoCompat.setCollectionItemInfo](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setCollectionItemInfo(java.lang.Object))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set collection info.** Add `Modifier.semantics { collectionInfo = CollectionInfo(rowCount, 1) }` on the container and `collectionItemInfo = CollectionItemInfo(index, 1, 0, 1)` on each item. `LazyColumn` sets the container part itself.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [CollectionInfo](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/CollectionInfo), [CollectionItemInfo](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/CollectionItemInfo), [LazyColumn](https://developer.android.com/reference/kotlin/androidx/compose/foundation/lazy/package-summary)

What the user hears with TalkBack: "Apples, 1 of 3, in list, 3 items"

### React Native

#### React Native

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Put the position in the label.** Add it to the label where it matters.

Docs: [accessibilityLabel](https://reactnative.dev/docs/accessibility#accessibilitylabel)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Put the position in the label.** Add it to the label where it matters; the Android bridge sets collection info on scrollables itself, iOS gets nothing.

Docs: [SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)

## Why

The web and Android both said "Apples, 1 of 3" with the list size; Android Views and Compose through collection info. iOS has nothing for custom lists, and the probe's three rows were read as plain text. React Native and Flutter have no explicit API, though Flutter's Android bridge sets collection info on scrollables itself.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| None | None | Exact | Exact | None | Weak | **None** |

## Screen reader output

Verbatim from the saved runs, section 18 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 18. aria-posinset and aria-setsize
A list where each item reports its position out of three.
list 3 items
•  Apples 1 of 3
•  Pears 2 of 3
•  Plums
end of list
end of 18. aria-posinset and aria-setsize region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
18. aria-posinset slash aria-setsize, Heading
Apples, 1 of 3
Pears, 2 of 3
Plums, 3 of 3
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
18. aria-posinset / aria-setsize. Heading
Apples. 1 of 3. In list. 3 items
Pears. 2 of 3
15. aria-valuenow / valuemin / valuemax / valuetext. Heading. Out of list
Plums. 3 of 3. In list. 3 items
Apples (Views). 1 of 3. In list. 3 items
Pears (Views). 2 of 3
Plums (Views). 3 of 3
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Apples", "Pears", "Plums", no position
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Apples, 1 of 3", "Pears, 2 of 3", "Plums, 3 of 3" with the position written into the labels
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Apples (Views), 1 of 3, in list, 3 items" for `setCollectionInfo()` + `setCollectionItemInfo()`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Apples, 1 of 3, in list, 3 items", "Pears, 2 of 3", "Plums, 3 of 3" for `collectionInfo` + `collectionItemInfo`
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "list 3 items", "Apples 1 of 3", "Pears 2 of 3", "Plums", "end of list"

---

Sources and index: [States and properties](../states-and-properties.md)
