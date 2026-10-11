# `table` / `grid` / `row` / `cell`

A table. Row and column on Android, nothing on iOS, header association nowhere.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Weak | Weak | Partial | Partial | Weak | Weak | **Weak** |

## What the tests show

The web reads the header with each cell: "row 2 of 3 Item Apples column 1 of 2". Compose's grid semantics gave "Item, row 1, column 1, in grid Prices, 3 rows, 2 columns" and positions for each cell, but never the header. iOS read "Prices, Item" on entering the grouped grid and then plain cells. No platform associates a cell with its header, which is a genuine WCAG 1.3.1 loss to flag in annotations.

## Screen reader output

Verbatim from the saved runs, section 35 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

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

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
35. table slash grid slash row slash cell, Heading
No table role; grid grouped with contain plus label
Prices, Item
Price
Apples
£1.20
Pears
£1.50
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
35. table / grid / row / cell. Heading. Out of list
collectionInfo rows and columns, collectionItemInfo per cell
Item. Row 1. Column 1. In grid Prices. 3 rows. 2 columns
Price. Column 2
Apples. Row 2. Column 1
£1.20. Column 2
Pears. Row 3. Column 1
£1.50. Column 2
```

## UIKit

**Rating: Weak.** Group the grid with `accessibilityContainerType = .semanticGroup` and a label, and put the header text into each cell's label if it matters.

API: none; `UICollectionView` container (workaround)

## SwiftUI

**Rating: Weak.** Use `.accessibilityElement(children: .contain)` with a label on the grid, and write the header into cell labels where the table needs it.

API: `Table` on macOS only; `Grid` has no semantics (workaround)

Notes from listening:

- iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Prices, Item" on entering the `.contain` grid, then "Price", "Apples", "£1.20", "Pears", "£1.50" with no row, column or header

## Android Views

**Rating: Partial.** Use the `GridView` class name with collection info giving rows and columns, and item info with the heading flag on header cells.

API: `className = GridView::class.java.name`; `setCollectionInfo(rows, cols)` + `setCollectionItemInfo(row, col, heading)` (state)

## Jetpack Compose

**Rating: Partial.** Use `LazyVerticalGrid`, or `collectionInfo(rows, columns)` with `collectionItemInfo` per cell.

API: `LazyVerticalGrid` sets `collectionInfo`; `collectionItemInfo` for cells (state)

Notes from listening:

- Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "Item, row 1, column 1, in grid Prices, 3 rows, 2 columns", "Price, column 2", "Apples, row 2, column 1", "£1.20, column 2"; position yes, header association no

## React Native

**Rating: Weak.** Use `role="grid"` for Android's grid announcements; `table`, `row` and `cell` do nothing on iOS.

API: `role="grid"` / `accessibilityRole="grid"` adds in-grid and out-of-grid announcements on Android; `role="table"`, `"row"`, `"cell"` accepted, no iOS trait (state / none)

## Flutter

**Rating: Weak.** The table roles reach only the web; group and label, and put headers into cell labels.

API: `SemanticsRole.table` / `.row` / `.cell` / `.columnHeader` exist; neither mobile bridge reads them (none)

## Web reference

- Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Prices table 2 columns, 3 rows", "Item column 1 of 2", "row 2 of 3 Item Apples column 1 of 2", "Price £1.20 column 2 of 2"; the header is read with each cell

---

Sources and index: [Roles](../roles.md)
