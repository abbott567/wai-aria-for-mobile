# `aria-checked`

**On the web:** The checked, unchecked or mixed state of a checkbox-like control, announced on focus and on change.

A web screen reader said: "Agree to terms ticked tickbox, then unticked"

**In short:** A checked state. Real on Android Views and the web; a switch on iOS; silent when unchecked in Compose.

## What to ask for

### iOS

- **UIKit: Yes, with a difference.** On iOS 17 and later use the `.toggleButton` trait with a value of "checked" or "unchecked". Before that, a button with the value text. API: `.toggleButton` trait + `accessibilityValue` (iOS 17+); before that, value text `"checked"`.
- **SwiftUI: Yes, with a difference.** Add the `.isToggle` trait and bind `.accessibilityValue` to "checked", "unchecked" or "mixed". A real checkbox role does not exist; `Toggle` is the native control. API: `.accessibilityAddTraits(.isToggle)` + value (iOS 17+); `Toggle` does it natively.

What the user hears with VoiceOver: "Agree to terms, Switch button, checked, then Unchecked"

### Android

- **Android Views: Yes, and it sounds the same.** Use the `CheckBox` widget, or give a custom node the `CheckBox` class name as well as checkable and checked. A checkable node of another class is silent when unchecked. API: `isCheckable` + `isChecked` on the node.
- **Jetpack Compose: Yes, with a difference.** Use `Modifier.toggleable(role = Role.Checkbox)` but expect TalkBack 17 to say nothing for the unchecked state; add a `stateDescription` of "not ticked" if that matters, or embed a Views `CheckBox`. API: `Modifier.toggleable()` or `semantics { toggleableState }`; on TalkBack 17 the unchecked state is silent and a toggle gives only a beep, unlike a native `CheckBox`.

What the user hears with TalkBack: "ticked, Agree to terms, tick box, then nothing when unchecked (Compose) or not ticked (a Views CheckBox)"

### React Native

- **React Native: Yes, with a difference.** Use `aria-checked` or `accessibilityState={{ checked }}`; "mixed" is accepted. On iOS the state is spoken as value text after the role. API: `aria-checked` / `accessibilityState={{ checked }}`.

### Flutter

- **Flutter: Only by a workaround.** Set `checked:`; on Android it becomes a `CheckBox`. On iOS the bridge speaks a value of "1" or "0", so supply a `value:` of "checked" or "unchecked" as well. API: `Semantics(checked:, mixed:)`; Android `CheckBox` class + `setChecked()`, mixed on API 36+; iOS gets the button trait plus a value of "1" / "0", which VoiceOver reads out literally as "Agree to terms, 1, button" (device test 25 Sep 2026 on a UIKit re-creation of that tree), and nothing for a radio.

## Why

The web says "ticked, tickbox" and announces "unticked" on toggle. iOS 17's toggle trait is announced as "switch button", so an iOS checkbox never sounds like a checkbox, though checked, unchecked and mixed are all spoken from the value. On Android the native `CheckBox` is exact: "ticked, tick box", then "not ticked" at once on toggle. A Compose `toggleable` with the checkbox role is not: TalkBack 17 said "ticked" when checked, nothing at all when unchecked, and only beeped on toggle. A custom Views node made checkable through a delegate behaved the same way, so the difference is the real `CheckBox` class. Flutter builds the same tree as UIKit's button plus a value of "1" or "0", which VoiceOver reads out literally.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: a dedicated API and it sounds the same. Partial: expressible, but through a value string or an action, or dropping information. Weak: only by a workaround. None: nothing carries it.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Partial | Partial | Exact | Partial | Partial | Weak | **Weak** |

## Screen reader output

Verbatim from the saved runs, section 6 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 6. aria-checked
A custom checkbox that is checked, and one that is mixed.
Agree to terms ticked tickbox
Select all mixed tickbox
end of 6. aria-checked region
[activation run on "Agree to terms"]
[focused] Agree to terms ticked tickbox
[activated] unticked Agree to terms tickbox
[moved away and back] Agree to terms unticked tickbox
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
6. aria-checked, Heading.
SwiftUl: is Toggle trait plus value (iOS 17)
Agree to terms, Switch button, checked, Double-tap to toggle setting.
UlKit: toggle Button trait plus value (iOS 17)
Agree to terms, Switch button checked, Double-tap to toggle setting.
Mixed: no iOS state, value text only
Select all, Switch button, mixed, Double-tap to toggle setting.
[activation run on "Agree to terms"]
[focused] Agree to terms, Switch button, checked, Double-tap to toggle setting.
[activated] Agree to terms, Switch button, checked,,Double-tap to toggle setting.
[moved away and back] Agree to terms, Switch button, checked, , Double-tap to toggle setting.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
6. aria-checked. Heading
Compose: toggleable(role = Checkbox); triStateToggleable for mixed. Views: isCheckable + isChecked
(hint) Double-tap to toggle.
ticked. Agree to terms. Tick box
(hint) Double-tap to toggle.
Partially ticked. Select all (mixed). Tick box
(hint) Double-tap to toggle.
ticked. Agree to terms (Views, custom checkable)
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 1 Oct 2026: "Agree to terms, switch button, checked, double tap to toggle setting" for the `.toggleButton` trait + value; activation said "Checked" and the value never changed because the probe had no handler, fixed afterwards, after which activation said "Unchecked"
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 1 Oct 2026: "Agree to terms, switch button, checked, double tap to toggle setting" for `.isToggle` + value; on toggle "Unchecked"; on return "Agree to terms, switch button, unchecked, double tap to toggle setting". Mixed: "Select all, switch button, mixed, double tap to toggle setting" and "Mixed" on activation, the value being the probe's own string
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Ticked, agree to terms, views, custom checkable, double tap to toggle" for a `TextView` whose node was made checkable and checked through a delegate; a double tap gave only a beep because the probe's click event carried no checked flag, fixed afterwards
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026, after the fix: "Agree to terms views custom checkable, double tap to toggle" with no state, and only a beep on double tap. A node dump showed the node checkable and unchecked at that moment, so the taps had worked; TalkBack 17 simply says nothing for an unchecked custom checkable node, on focus or on change, while saying "Ticked" when it is checked
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 1 Oct 2026: "Ticked, agree to terms, tickbox, double tap to toggle" for `toggleable(role = Checkbox)`; on toggle only a muted beep; on return "Agree to terms, tickbox, double tap to toggle" with no unticked state spoken. Mixed: "Partially ticked, select all mixed, tickbox, double tap to toggle" for `triStateToggleable(Indeterminate)`, unchanged on activation by design
- **Flutter:** iPhone 16e, iOS 26.0, VoiceOver, 25 Sep 2026: "Agree to terms, 1, button", then "Agree to terms, 0" on activation, for a UIKit re-creation of the tree Flutter's bridge builds
- **Web:** Safari on macOS with VoiceOver, 1 Oct 2026: "ticked, tickbox, agree to terms, ticked, tickbox"; "white rectangle, select all, mixed, tickbox" where the rectangle was an unhidden glyph in the probe; neither responded to Space or Enter because the probe lacked a key handler, fixed afterwards, after which Space gave "unticked"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, activation over AppleScript: "Agree to terms ticked tickbox"; after activation "unticked Agree to terms tickbox" at once; on return "Agree to terms unticked tickbox"

---

Sources and index: [Appt accessibility-state](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-state), [States and properties](../states-and-properties.md)
