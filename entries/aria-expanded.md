# `aria-expanded`

**On the web:** Tells the user whether a disclosure or menu button is open, and announces the change when it opens.

A web screen reader said: "Show details collapsed button, then expanded on activation"

**In short:** A control that reports expanded or collapsed. Value text on iOS, actions on Android, nothing on Flutter's iOS side.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Expose the state as the value.** Set the control's `accessibilityValue` to "Collapsed" or "Expanded" and update it whenever the state changes. VoiceOver reads "Show details, collapsed, button" on focus and announces the new value when it changes, which matches the web.

Docs: [accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue)

#### SwiftUI

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Expose the state as the value.** Add `.accessibilityValue(isExpanded ? "Expanded" : "Collapsed")` to the button, bound to the state. VoiceOver reads "Show details, collapsed, button" and announces "expanded" when it changes.

Docs: [accessibilityValue](https://developer.apple.com/documentation/swiftui/view/accessibilityvalue(_:))

What the user hears with VoiceOver: "Show details, Collapsed, Button, then Show details, expanded"

### Android

#### Android Views

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Add the expand and collapse actions.** Add `ACTION_EXPAND` when collapsed and `ACTION_COLLAPSE` when expanded to the node's info (`AccessibilityActionCompat.ACTION_EXPAND`), and handle both in `performAccessibilityAction`. TalkBack reads the state on focus, "collapsed, Show details, button", and offers the action.

Docs: [AccessibilityActionCompat.ACTION_EXPAND](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat.AccessibilityActionCompat#ACTION_EXPAND()), [AccessibilityActionCompat.ACTION_COLLAPSE](https://developer.android.com/reference/androidx/core/view/accessibility/AccessibilityNodeInfoCompat.AccessibilityActionCompat#ACTION_COLLAPSE()), [View.performAccessibilityAction](https://developer.android.com/reference/android/view/View#performAccessibilityAction(int,%20android.os.Bundle))

**Also announce the change.** If the user must hear the change at the moment it happens, also call `ViewCompat.setStateDescription(view, "Expanded" or "Collapsed")` on each change. TalkBack then announces "Expanded" at once, but reads the state twice on focus, "collapsed, collapsed". Choose which matters more.

Docs: [ViewCompat.setStateDescription](https://developer.android.com/reference/androidx/core/view/ViewCompat#setStateDescription(android.view.View,java.lang.CharSequence))

#### Jetpack Compose

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Add the expand and collapse actions.** Add `Modifier.semantics { if (expanded) collapse { ...; true } else expand { ...; true } }` to the control. TalkBack reads "collapsed, Show details, button" on focus and offers the action, but a change made by activating the control is only a beep.

Docs: [semantics](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

**Also announce the change.** If the change must be announced at once, add `stateDescription = if (expanded) "Expanded" else "Collapsed"` to the same semantics block. TalkBack then says "Expanded" on activation, at the cost of "collapsed, collapsed" on focus.

Docs: [stateDescription](https://developer.android.com/reference/kotlin/androidx/compose/ui/semantics/package-summary)

What the user hears with TalkBack: "collapsed, Show details, button, then only a beep on activation"

### React Native

#### React Native

**Works like the web, with differences.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.

**Set the expanded state.** Add `aria-expanded={isOpen}` (or `accessibilityState={{ expanded: isOpen }}`). On Android it becomes the expand and collapse actions; on iOS React Native appends "expanded" or "collapsed" to the value string.

Docs: [aria-expanded](https://reactnative.dev/docs/accessibility#aria-expanded), [accessibilityState](https://reactnative.dev/docs/accessibility#accessibilitystate)

### Flutter

#### Flutter

**No equivalent.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

**Set expanded, and put it in the label for iOS.** Pass `expanded:` with `onExpand` and `onCollapse` to `Semantics`. Only Android hears it, as actions; the iOS bridge ignores it entirely, so also put "collapsed" or "expanded" in the `value:` so VoiceOver has something to read.

Docs: [SemanticsProperties.expanded](https://api.flutter.dev/flutter/semantics/SemanticsProperties/expanded.html), [SemanticsProperties.onExpand](https://api.flutter.dev/flutter/semantics/SemanticsProperties/onExpand.html), [SemanticsProperties.onCollapse](https://api.flutter.dev/flutter/semantics/SemanticsProperties/onCollapse.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html), [SemanticsProperties.value](https://api.flutter.dev/flutter/semantics/SemanticsProperties/value.html)

## Why

The web says "Show details, collapsed, button" and announces the change at once. iOS has no trait, but a value string sounds identical: "Show details, Collapsed, Button", then "Show details, expanded" on activation. Android models the state as expand and collapse actions, and TalkBack 17 does speak "collapsed" from the actions alone on focus, but a change is only a beep. Adding a state description makes the change audible at the cost of "Collapsed, collapsed" on focus. Neither Android form gives both at once, which is why it stays Partial. Flutter's iOS bridge ignores the expanded flag entirely.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Partial | Partial | Partial | None | **None** |

## Screen reader output

Verbatim from the saved runs, section 5 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 13 Oct 2026)

```
heading level 2 5. aria-expanded
A disclosure button that reports expanded or collapsed.
Show details collapsed button
end of 5. aria-expanded region
[activation run on "Show details"]
[focused] Show details collapsed button
[activated] Show details expanded button
[moved away and back] Show details expanded button
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026)

```
5. aria-expanded, Heading.
Show details Collapsed, Button
Show details (UlKit), Collapsed, Button
[activation run on "Show details"]
[focused] Show details Collapsed, Button
[activated] A11y probe, Heading.
[moved away and back] A11y probe, Heading
[activation run on "Show details (UIKit)"]
[focused] Show details (UlKit), Collapsed, Button
[activated] Show details (UlKit), Collapsed, Button
[moved away and back] Show details (UlKit), Collapsed, Button
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026)

```
5. aria-expanded. Heading
(hint) Double-tap to activate.. Actions available; use Tap with three fingers to view.
collapsed. Show details. Button
(hint) Double-tap to activate.. Actions available; use Tap with three fingers to view.
collapsed. Collapsed. Show details (announces the change). Button
(hint) Double-tap to activate.. Actions available; use Tap with three fingers to view.
collapsed. SHOW DETAILS (VIEWS). Button
(hint) Double-tap to activate.. Actions available; use Tap with three fingers to view.
collapsed. Collapsed. SHOW DETAILS (VIEWS, ANNOUNCES THE CHANGE). Button
[activation run on "Show details"]
[focused] collapsed. Show details. Button
[moved away] 1. aria-label. Heading
[back] (hint) Double-tap to activate.. Actions available; use Tap with three fingers to view.
expanded. Show details. Button
[activation run on "Show details (announces the change)"]
[focused] collapsed. Collapsed. Show details (announces the change). Button
[activated] Expanded=5
[moved away] 1. aria-label. Heading
[back] (hint) Double-tap to activate.. Actions available; use Tap with three fingers to view.
expanded. Expanded. Show details (announces the change). Button
[activation run on "Show details (Views)"]
[focused] collapsed. SHOW DETAILS (VIEWS). Button
[moved away] 3. aria-describedby. Heading
[back] (hint) Double-tap to activate.. Actions available; use Tap with three fingers to view.
expanded. SHOW DETAILS (VIEWS). Button
[activation run on "Show details (Views, announces the change)"]
[focused] collapsed. Collapsed. SHOW DETAILS (VIEWS, ANNOUNCES THE CHANGE). Button
[activated] Expanded=5
[moved away] 3. aria-describedby. Heading
[back] (hint) Double-tap to activate.. Actions available; use Tap with three fingers to view.
expanded. Expanded. SHOW DETAILS (VIEWS, ANNOUNCES THE CHANGE). Button
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, from the Caption Panel, rebuilt probe: "Show details (UIKit), Collapsed, Button" for `accessibilityValue`
- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026, by ear with the Caption Panel, rebuilt probe: after a double tap "Show details (UIKit), Expanded", and on the next "Show details (UIKit), Collapsed"; the label and the new value were read together
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Show details, collapsed, button" with `accessibilityValue`; after activation "Show details, expanded"; then "Delivery takes 3 to 5 days"
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Collapsed, collapsed, show details views, button, double tap to activate, actions available..." for a button with `ACTION_EXPAND` added and `setStateDescription("Collapsed")`. Double tap did nothing and the expand action said "action not supported" because the probe had not implemented either; fixed afterwards
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026, after the fix: "Collapsed, show details views actions only, button, double tap to activate, actions available, use tap with three fingers to view"; on activation only a muted beep until focus left and returned, then "Expanded, show details views actions only, button..."
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026, from TalkBack's log, rebuilt probe: "collapsed, Show details (Views), button" for the expand action alone, with nothing announced on toggle and "expanded" on return; with `setStateDescription` as well, "Expanded" at once on toggle and "collapsed, collapsed" on focus
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Collapsed, collapsed, show details, button, double tap to activate, actions available, swipe up or swipe down and double tap to activate" with both the expand action and `stateDescription = "Collapsed"`; after activation "Expanded, expanded, show details, button..."; then "Delivery takes 3 to 5 days". The state was spoken once by TalkBack from the action and once from the description
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026, second pass: actions only, "Collapsed, show details, actions only, button, double tap to activate, actions available, use tap with three fingers to view"; on activation only a muted beep, no announcement, until focus left and returned, then "Expanded, show details, actions only, button...". Actions plus stateDescription, "Collapsed, collapsed, show details, actions plus state description, button..."; on activation "Expanded" at once; on return "Expanded, expanded, ..."
- **Web:** Safari on macOS with VoiceOver, 1 Oct 2026: "Show details, collapsed, button"; after activation "Show details, expanded, button"; then "Delivery takes 3 to 5 days"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Show details collapsed button"; after activation "Show details expanded button" at once

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
