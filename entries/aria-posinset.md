# `aria-posinset` / `aria-setsize`

Position in a set. Android only.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| None | None | Exact | Exact | None | Weak | **None** |

## What the tests show

The web and Android both said "Apples, 1 of 3" with the list size; Android Views and Compose through collection info. iOS has nothing for custom lists, and the probe's three rows were read as plain text. React Native and Flutter have no explicit API, though Flutter's Android bridge sets collection info on scrollables itself.

## Screen reader output

Verbatim from the saved runs, section 18 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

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

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
18. aria-posinset slash aria-setsize, Heading
No API; three plain rows
Apples
Pears
Plums
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
18. aria-posinset / aria-setsize. Heading
Compose: collectionInfo + collectionItemInfo. Views: setCollectionInfo + setCollectionItemInfo
Apples. 1 of 3. In list. 3 items
Pears. 2 of 3
Plums. 3 of 3
Apples (Views). 1 of 3. In list. 3 items
Pears (Views). 2 of 3
Plums (Views). 3 of 3
```

## UIKit

**Rating: None.** Nothing. Put the position in the label if it matters, or use a `UITableView`, which still does not announce position.

API: none (none)

## SwiftUI

**Rating: None.** Nothing native; add the position to the label where it matters.

API: none (none)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Apples", "Pears", "Plums", no position

## Android Views

**Rating: Exact.** Set `setCollectionInfo()` on the container and `setCollectionItemInfo()` on each item.

API: `setCollectionInfo()` + `setCollectionItemInfo()` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Apples (Views), 1 of 3, in list, 3 items" for `setCollectionInfo()` + `setCollectionItemInfo()`

## Jetpack Compose

**Rating: Exact.** Set `collectionInfo` on the container and `collectionItemInfo` on each item; `LazyColumn` does the container part itself.

API: `semantics { collectionInfo; collectionItemInfo }` (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Apples, 1 of 3, in list, 3 items", "Pears, 2 of 3", "Plums, 3 of 3" for `collectionInfo` + `collectionItemInfo`

## React Native

**Rating: None.** Nothing; add the position to the label.

API: none (none)

## Flutter

**Rating: Weak.** Nothing explicit; the Android bridge sets collection info on scrollables, iOS gets nothing.

API: none explicit; the Android bridge sets collection info on scrollables itself (workaround)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "list 3 items", "Apples 1 of 3", "Pears 2 of 3", "Plums", "end of list"

---

Sources and index: [States and properties](../states-and-properties.md)
