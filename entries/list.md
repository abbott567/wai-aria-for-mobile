# `list` / `listitem`

**On the web:** A list of items, announced with its size and each item's position.

A web screen reader said: "list 3 items; Apples 1 of 3"

**In short:** A list. Android announces it; iOS never does.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use a table or collection view, and accept no announcement.** Use `UITableView` or `UICollectionView` for the container. VoiceOver never says list or position, so if the count matters put it in a heading above the list.

Docs: [UITableView](https://developer.apple.com/documentation/uikit/uitableview), [UICollectionView](https://developer.apple.com/documentation/uikit/uicollectionview)

#### SwiftUI

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Use List, and accept no announcement.** Use `List` for the container. VoiceOver never says list, position or count on iOS, so if the number of items matters put it in a heading above the list, for example "3 items".

Docs: [List](https://developer.apple.com/documentation/swiftui/list)

What the user hears with VoiceOver: "Apples, with nothing about a list"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use RecyclerView or collection info.** Use `RecyclerView` or `ListView`, which report the list, or on a custom container set `setCollectionInfo()` with `setCollectionItemInfo()` on each row. TalkBack reads "Apples, 1 of 3, in list, 3 items".

Docs: [RecyclerView](https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView), [ListView](https://developer.android.com/reference/android/widget/ListView), [AccessibilityNodeInfoCompat.setCollectionInfo](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setCollectionInfo(java.lang.Object)), [AccessibilityNodeInfoCompat.setCollectionItemInfo](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setCollectionItemInfo(java.lang.Object))

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use LazyColumn.** Use `LazyColumn`, which sets collection info itself; on a custom container set `collectionInfo` and `collectionItemInfo`. There is no ordered list.

Docs: [LazyColumn](https://developer.android.com/reference/kotlin/androidx/compose/foundation/lazy/package-summary), [collectionInfo](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "Apples, 1 of 3, in list, 3 items"

### React Native

#### React Native

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**List roles.** Set `role="list"` on the container and `"listitem"` on items; Android only.

Docs: [role](https://reactnative.dev/docs/accessibility#role)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**List roles.** Use `SemanticsRole.list` and `listItem`; Android gets a list, iOS nothing.

Docs: [SemanticsRole](https://api.flutter.dev/flutter/dart-ui/SemanticsRole.html)

## Why

The web says "list 3 items", each item "1 of 3", and the ordered list numbers its items. Android matched the list and position in both Views and Compose. iOS read the rows as plain text with no list, position or count, for SwiftUI and UIKit alike. No platform distinguishes ordered from unordered.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Exact | Exact | Weak | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 34 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 34. list and listitem
list 3 items
•  Apples 1 of 3
•  Pears 2 of 3
•  Plums 3 of 3
end of list
list 2 items
1.  Boil water 1 of 2
2.  Add tea 2 of 2
end of list
end of 34. list and listitem region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
34. list slash listitem, Heading
3 items, Heading.
Apples
Pears
Plums
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
34. list / listitem. Heading
32. heading. Heading. Out of list
(hint) Double-tap to activate.
Pears (Views). 2 of 3. In list. 3 items
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Apples", "Pears", "Plums", nothing about a list
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "3 items, Heading." then "Apples", "Pears", "Plums" with the count in a heading above the list
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "Apples (Views), 1 of 3, in list, 3 items" for a `ListView`
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Apples, 1 of 3, in list, 3 items", "Pears, 2 of 3", "Plums, 3 of 3"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "list 3 items", "Apples 1 of 3" ... "end of list"; the ordered list as "list 2 items", "1. Boil water 1 of 2", "2. Add tea 2 of 2"

---

Sources and index: [Appt element-position](https://github.com/appt-org/accessibility-code-examples/tree/main/element-position), [Roles](../roles.md)
