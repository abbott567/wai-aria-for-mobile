# `table` / `grid` / `row` / `cell`

**On the web:** A table whose cells are read with their row and column headers.

A web screen reader said: "row 2 of 3 Item Apples column 1 of 2"

**In short:** A table. Row and column on Android, nothing on iOS, header association nowhere.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Group the grid and put headers in the cells.** Put the cells in a container with `accessibilityContainerType = .semanticGroup` and a label such as "Prices". VoiceOver speaks the name on entry and then plain cells, so if the header matters write it into each cell's label, for example "Price, £1.20".

Docs: [accessibilityContainerType](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitycontainertype)

#### SwiftUI

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Group the grid and put headers in the cells.** Wrap the grid in `.accessibilityElement(children: .contain)` with `.accessibilityLabel("Prices")`, and include the header in each cell's label where the table needs it.

Docs: [accessibilityElement](https://developer.apple.com/documentation/swiftui/view/accessibilityelement(children:)), [accessibilityLabel](https://developer.apple.com/documentation/swiftui/view/accessibilitylabel(_:))

What the user hears with VoiceOver: "Prices, Item, then plain cells"

### Android

#### Android Views

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Collection info with rows and columns.** Set the container's class name to `android.widget.GridView` with `setCollectionInfo(rows, columns)` and `setCollectionItemInfo(row, 1, column, 1, isHeading)` on each cell. TalkBack reads "Item, row 1, column 1, in grid Prices, 3 rows, 2 columns". It never reads a cell's header, so put the header in the cell's description if it matters.

Docs: [GridView](https://developer.android.com/reference/android/widget/GridView), [AccessibilityNodeInfoCompat.setCollectionInfo](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setCollectionInfo(java.lang.Object)), [AccessibilityNodeInfoCompat.setCollectionItemInfo](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat#setCollectionItemInfo(java.lang.Object))

#### Jetpack Compose

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Collection info with rows and columns.** Use `LazyVerticalGrid`, or `Modifier.semantics { collectionInfo = CollectionInfo(rows, columns) }` on the container and `collectionItemInfo` on each cell. TalkBack reads row and column, not the header.

Docs: [LazyVerticalGrid](https://developer.android.com/reference/kotlin/androidx/compose/foundation/lazy/grid/package-summary), [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [CollectionInfo](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/CollectionInfo)

What the user hears with TalkBack: "Item, row 1, column 1, in grid Prices, 3 rows, 2 columns"

### React Native

#### React Native

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Grid role.** Set `role="grid"` for Android's grid announcements. `table`, `row` and `cell` do nothing on iOS; put headers into cell labels.

Docs: [role](https://reactnative.dev/docs/accessibility#role)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Group and label.** The table roles reach only the web. Merge each row with `MergeSemantics` or group the grid with a `label:`, and put headers into cell labels.

Docs: [MergeSemantics](https://api.flutter.dev/flutter/widgets/MergeSemantics-class.html), [SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)

## Why

The web reads the header with each cell: "row 2 of 3 Item Apples column 1 of 2". Compose's grid semantics gave "Item, row 1, column 1, in grid Prices, 3 rows, 2 columns" and positions for each cell, but never the header. iOS read "Prices, Item" on entering the grouped grid and then plain cells. No platform associates a cell with its header, which is a genuine WCAG 1.3.1 loss to flag in annotations.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Partial | Partial | Weak | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 35 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 35. table, grid, row, cell
Prices table 2 columns, 3 rows
Item column 1 of 2
Price column 2 of 2
row 2 of 3 Item Apples column 1 of 2
Price £1.20 column 2 of 2
row 3 of 3 Item Pears column 1 of 2
Price £1.50 column 2 of 2
end of table
end of 35. table, grid, row, cell region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
35. table slash grid slash row slash cell, Heading
Prices, Item
Price
Apples
Price, £1.20
Pears
Price, £1.50
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
35. table / grid / row / cell. Heading. Out of list
Item. Row 1. Column 1. In grid Prices. 3 rows. 2 columns
Price. Column 2
Apples. Row 2. Column 1
£1.20. Column 2
Pears. Row 3. Column 1
£1.50. Column 2
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Prices, Item" on entering the `.contain` grid, then "Price", "Apples", "£1.20", "Pears", "£1.50" with no row, column or header
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Prices, Item" on entry, then "Price, £1.20" with the header written into the cell label
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Item, row 1, column 1, in grid Prices, 3 rows, 2 columns", "Price, column 2", "Apples, row 2, column 1", "£1.20, column 2"; position yes, header association no
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Prices table 2 columns, 3 rows", "Item column 1 of 2", "row 2 of 3 Item Apples column 1 of 2", "Price £1.20 column 2 of 2"; the header is read with each cell

---

Sources and index: [Roles](../roles.md)
