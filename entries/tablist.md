# `tablist` / `tab` / `tabpanel`

**On the web:** A set of tabs, the selected one shown with its panel.

A web screen reader said: "Summary selected tab, 1 of 2; Summary tab panel"

**In short:** Tabs. Position and selection everywhere; a panel role nowhere.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Tab bar trait on a container of selectable buttons.** Use `UITabBar`, or put the tab buttons in a container with the `.tabBar` trait and the `.selected` trait on the current one. VoiceOver reads "selected, Summary, tab, 1 of 2". Give the panel a heading; there is no panel role.

Docs: [UITabBar](https://developer.apple.com/documentation/uikit/uitabbar), [UIAccessibilityTraits.tabBar](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/tabbar), [UIAccessibilityTraits.selected](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/selected)

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Tab bar trait on a contained group.** Use `TabView`, or put the tab buttons in `.accessibilityElement(children: .contain)` with `.accessibilityAddTraits(.isTabBar)` and `.isSelected` on the current tab. VoiceOver reads "Order, selected, Summary, tab, 1 of 2".

Docs: [TabView](https://developer.apple.com/documentation/swiftui/tabview), [accessibilityElement](https://developer.apple.com/documentation/swiftui/view/accessibilityelement(children:)), [accessibilityAddTraits](https://developer.apple.com/documentation/swiftui/view/accessibilityaddtraits(_:)), [AccessibilityTraits.isTabBar](https://developer.apple.com/documentation/swiftui/accessibilitytraits/istabbar), [AccessibilityTraits.isSelected](https://developer.apple.com/documentation/swiftui/accessibilitytraits/isselected)

What the user hears with VoiceOver: "Order, selected, Summary, Tab, 1 of 2"

### Android

#### Android Views

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use TabLayout.** Use `TabLayout` from the Material components, which exposes tabs with their position and selection. Setting the `TabWidget` class name on a container of buttons does not make the children tabs: TalkBack read them as "selected, Summary, button" and "Items, button".

Docs: [TabLayout](https://developer.android.com/reference/com/google/android/material/tabs/TabLayout), [TabWidget](https://developer.android.com/reference/android/widget/TabWidget)

#### Jetpack Compose

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Use TabRow.** Use `TabRow` with `Tab`; TalkBack reads "selected, Summary, tab, 1 of 2" and announces "selected" on change. For custom tabs use `selectable(role = Role.Tab)` in a `selectableGroup()`.

Docs: [TabRow](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary), [selectable](https://developer.android.com/reference/kotlin/androidx/compose/foundation/selection/package-summary), [role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary), [Role](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/Role)

What the user hears with TalkBack: "selected, Summary, tab, 1 of 2"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Tab bar on the container, tab on the items.** Set `accessibilityRole="tabbar"` on the container for the iOS trait and `role="tab"` with `accessibilityState={{ selected }}` on each tab.

Docs: [accessibilityRole](https://reactnative.dev/docs/accessibility#accessibilityrole), [role](https://reactnative.dev/docs/accessibility#role), [accessibilityState](https://reactnative.dev/docs/accessibility#accessibilitystate)

### Flutter

#### Flutter

**Possible only as a workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.

**Selected on the active tab.** Pass `selected: true` to the active tab; the tab roles reach only the web.

Docs: [SemanticsProperties.selected](https://api.flutter.dev/flutter/semantics/SemanticsProperties/selected.html)

## Why

The web says "Summary selected tab, 1 of 2" and names the panel. iOS 17's tab bar trait on a container gave "Order, selected, Summary, Tab, 1 of 2"; Compose's `TabRow` gave "selected, Summary, tab, 1 of 2" and announced "selected" on activation. No platform has a tab panel role; the panel was read as plain text. Flutter's tab roles reach only the web.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 36 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 36. tablist, tab, tabpanel
Order tab group
Summary selected tab, 1 of 2
Items tab, 2 of 2
end of Order tab group
Summary tab panel
Two items, £2.70
end of Summary tab panel
end of 36. tablist, tab, tabpanel region
[activation run on "Items"]
[focused] Items tab, 2 of 2
[activated] Items selected tab, 2 of 2
[moved away and back] Items selected tab, 2 of 2
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
tab slash tabpanel, Heading 36. tablist slash
Order, selected, Summary, Tab, 1 of 2
Items, Tab, 2 of 2
Two items, £2.70
selected, Summary, Tab, 1 of 2
Items, Tab, 2 of 2
[activation run on "Items"]
[focused] Order, Items, Tab, 2 of 2
[activated] Order, Items, Tab, 2 of 2
[moved away and back] selected, Items, Tab, 2 of 2
[activation run on "Summary"]
[focused] Order, selected, Summary, Tab, 1 of 2
[activated] Order, selected, Summary, Tab, 1 of 2
[moved away and back] Order, selected, Summary, Tab, 1 of 2
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
36. tablist / tab / tabpanel. Heading. Out of grid Prices
Summary. 1 of 2. In list. 2 items
selected. Summary. Tab. 1 of 2. In list. 2 items
(hint) Double-tap to activate.
Items. Tab. 2 of 2
Two items, £2.70. Out of list
selected. SUMMARY (VIEWS). 1 of 2. In list. 2 items
(hint) Double-tap to select
Items (Views). Tab. 2 of 2
[activation run on "Items"]
[focused] Items. Tab. 2 of 2. In list. 2 items
[activated] Items
selected
[moved away] Plums. 3 of 3. In list. 3 items
[back] selected. Items. Tab. 2 of 2. In list. 2 items
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "selected, Summary, Tab, 1 of 2" and "Items, Tab, 2 of 2" for buttons in a container with the `.tabBar` trait
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, by ear with the Caption Panel, rebuilt probe: after a double tap on the Items tab "Selected, Items, tab, 2 of 2"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Order, selected, Summary, Tab, 1 of 2" and "Items, Tab, 2 of 2" for buttons inside a `.contain` container with the `.isTabBar` trait; the panel text was "Two items, £2.70" with no role
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the Items tab announced nothing at once; on return it read "selected, Items, Tab, 2 of 2"
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "selected, Summary (Views), button" and "Items (Views), button" for buttons inside a container with the `TabWidget` class name; no tab role
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe, with a Material `TabLayout`: "selected, Summary (Views), 1 of 2, in list, 2 items" and "Items (Views), tab, 2 of 2"; activating Items was followed on return by "selected, Items (Views), 2 of 2"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "selected, Summary, tab, 1 of 2, in list, 2 items", "Items, tab, 2 of 2" for a `TabRow`; clicking Items was followed by "Items" then "selected"; the panel text was "Two items, £2.70, out of list" with no panel role
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Order tab group", "Summary selected tab, 1 of 2", "Items tab, 2 of 2", "Summary tab panel", "Two items, £2.70", "end of Summary tab panel"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Items tab, 2 of 2"; after activation "Items selected tab, 2 of 2" at once

---

Sources and index: [Roles](../roles.md)
