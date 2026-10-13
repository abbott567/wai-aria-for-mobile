# `tablist` / `tab` / `tabpanel`

**On the web:** A set of tabs, the selected one shown with its panel.

A web screen reader said: "Summary selected tab, 1 of 2; Summary tab panel"

**In short:** Tabs. Position and selection everywhere; a panel role nowhere.

## What to ask for

### iOS

- **UIKit: Yes, with a difference.** Use `UITabBar`, or the `.tabBar` trait on a container of selectable buttons. API: `.tabBar` trait on any element that represents an ordered list of tabs (iOS 10+); `UITabBar` items announce "tab, 1 of 3" + `.selected`.
- **SwiftUI: Yes, with a difference.** Use `TabView`, or `.isTabBar` on a `.contain` container whose children carry `.isSelected`. API: `TabView`; `.isTabBar` trait on a `.contain` container (iOS 17+), which gives "Tab, 1 of 2" on the children.

What the user hears with VoiceOver: "Order, selected, Summary, Tab, 1 of 2"

### Android

- **Android Views: Yes, with a difference.** Use `TabLayout`, or the `TabWidget` class name with `isSelected` on items. API: `className = TabWidget::class.java.name` or `TabLayout`; items use `isSelected`.
- **Jetpack Compose: Yes, with a difference.** Use `TabRow` with `Tab`, or `selectable(role = Role.Tab)` in a `selectableGroup()`. API: `Modifier.selectable(role = Role.Tab)`; `Tab` composable sets it; `selectableGroup()` on the row.

What the user hears with TalkBack: "selected, Summary, tab, 1 of 2"

### React Native

- **React Native: Yes, with a difference.** Use `accessibilityRole="tabbar"` on the container for the iOS trait and `role="tab"` with `accessibilityState={{ selected }}` on items. API: `accessibilityRole="tabbar"` maps to the iOS tab bar trait; `role="tablist"` / `accessibilityRole="tablist"` and `role="tab"` / `accessibilityRole="tab"` + `accessibilityState={{ selected }}` are spoken as value text on iOS; `role="tabpanel"` is accepted and does nothing.

### Flutter

- **Flutter: Only by a workaround.** Use `selected:` on the active tab; the tab roles reach only the web. API: `SemanticsRole.tabBar` / `.tab` / `.tabPanel` exist; neither mobile bridge reads them; `selected` marks the active tab.

## Why

The web says "Summary selected tab, 1 of 2" and names the panel. iOS 17's tab bar trait on a container gave "Order, selected, Summary, Tab, 1 of 2"; Compose's `TabRow` gave "selected, Summary, tab, 1 of 2" and announced "selected" on activation. No platform has a tab panel role; the panel was read as plain text. Flutter's tab roles reach only the web.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 36 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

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

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
tab slash tabpanel, Heading 36. tablist slash
is Tab Bar on the container (iOS 17), is Selected on the tab
Order, selected, Summary, Tab, 1 of 2
Items, Tab, 2 of 2
Two items, £2.70
[activation run on "Items"]
[focused] Order, Items, Tab, 2 of 2
[activated] Order, Items, Tab, 2 of 2
[moved away and back] selected, Items, Tab, 2 of 2
[activation run on "Summary"]
[focused] Order, selected, Summary, Tab, 1 of 2
[activated] Order, selected, Summary, Tab, 1 of 2
[moved away and back] Order, selected, Summary, Tab, 1 of 2
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
36. tablist / tab / tabpanel. Heading. Out of grid Prices
selected. Summary. Tab. 1 of 2. In list. 2 items
Summary
(hint) Double-tap to activate.
Items. Tab. 2 of 2
Two items, £2.70. Out of list
[activation run on "Items"]
[focused] Items. Tab. 2 of 2. In list. 2 items
[activated] Items
selected
[moved away] 31. progressbar. Heading. Out of list
[back] selected. Items. Tab. 2 of 2. In list. 2 items
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Order, selected, Summary, Tab, 1 of 2" and "Items, Tab, 2 of 2" for buttons inside a `.contain` container with the `.isTabBar` trait; the panel text was "Two items, £2.70" with no role
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: activating the Items tab announced nothing at once; on return it read "selected, Items, Tab, 2 of 2"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "selected, Summary, tab, 1 of 2, in list, 2 items", "Items, tab, 2 of 2" for a `TabRow`; clicking Items was followed by "Items" then "selected"; the panel text was "Two items, £2.70, out of list" with no panel role
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "Order tab group", "Summary selected tab, 1 of 2", "Items tab, 2 of 2", "Summary tab panel", "Two items, £2.70", "end of Summary tab panel"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Items tab, 2 of 2"; after activation "Items selected tab, 2 of 2" at once

---

Sources and index: [Roles](../roles.md)
