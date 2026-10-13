# `list` / `listitem`

**On the web:** A list of items, announced with its size and each item's position.

A web screen reader said: "list 3 items; Apples 1 of 3"

**In short:** A list. Android announces it; iOS never does.

## What to ask for

### iOS

- **UIKit: Only by a workaround.** Use `UITableView` or `UICollectionView` for the container semantics, and accept that VoiceOver says nothing about lists; put a count in a heading if it matters. API: none; `UITableView` and `UICollectionView` give container semantics, VoiceOver never says "list".
- **SwiftUI: Only by a workaround.** Use `List`; same limits as UIKit. API: `List`.

What the user hears with VoiceOver: "Apples, with nothing about a list"

### Android

- **Android Views: Yes, and it sounds the same.** Use `RecyclerView` or `ListView`, or collection info on a custom container with item info on rows. API: `className = ListView::class.java.name` / `RecyclerView`; `setCollectionInfo()` on the container, `setCollectionItemInfo()` on rows.
- **Jetpack Compose: Yes, and it sounds the same.** Use `LazyColumn`, which sets collection info itself; add `collectionItemInfo` on custom items. API: `LazyColumn` sets `collectionInfo`; `semantics { collectionInfo; collectionItemInfo }` on custom.

What the user hears with TalkBack: "Apples, 1 of 3, in list, 3 items"

### React Native

- **React Native: Only by a workaround.** Use `role="list"` and `"listitem"`; Android only. API: `role="list"` / `accessibilityRole="list"` and `role="listitem"`, Android only; nothing on iOS.

### Flutter

- **Flutter: Only by a workaround.** Use `SemanticsRole.list` and `listItem`; Android gets a list view, iOS nothing. API: `SemanticsRole.list` / `.listItem`; Android `ListView` class, and scrollables get collection info from the bridge anyway; iOS nothing.

## Why

The web says "list 3 items", each item "1 of 3", and the ordered list numbers its items. Android matched the list and position in both Views and Compose. iOS read the rows as plain text with no list, position or count, for SwiftUI and UIKit alike. No platform distinguishes ordered from unordered.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Exact | Exact | Weak | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 34 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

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

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
listitem, Heading 34. list slash
VoiceOver has no list announcement; three rows
A11y probe, Heading.
Apples
Pears
Plums
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
34. list / listitem. Heading
Compose: collectionInfo. Views: ListView class name + collection info
(hint) 'Swipe up' or 'Swipe down' to adjust
2. Slider. Out of list
Plums. 3 of 3. In list. 3 items
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Apples", "Pears", "Plums", nothing about a list
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Apples, 1 of 3, in list, 3 items", "Pears, 2 of 3", "Plums, 3 of 3"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "list 3 items", "Apples 1 of 3" ... "end of list"; the ordered list as "list 2 items", "1. Boil water 1 of 2", "2. Add tea 2 of 2"

---

Sources and index: [Appt element-position](https://github.com/appt-org/accessibility-code-examples/tree/main/element-position), [Roles](../roles.md)
