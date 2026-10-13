# `slider`

**On the web:** A control for choosing a value in a range by moving along it.

A web screen reader said: "60 Brightness slider"

**In short:** A slider. Exact everywhere.

## What to ask for

Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.

### iOS

#### UIKit

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use UISlider or the adjustable trait.** Use `UISlider`, or on a custom view add the `.adjustable` trait with `accessibilityValue` and `accessibilityIncrement()` / `accessibilityDecrement()`. VoiceOver reads "Brightness, 60 per cent, adjustable".

Docs: [UISlider](https://developer.apple.com/documentation/uikit/uislider), [UIAccessibilityTraits.adjustable](https://developer.apple.com/documentation/uikit/uiaccessibilitytraits/adjustable), [accessibilityValue](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityvalue), [accessibilityIncrement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilityincrement()), [accessibilityDecrement](https://developer.apple.com/documentation/objectivec/nsobject-swift.class/accessibilitydecrement())

#### SwiftUI

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use Slider.** Use `Slider`; VoiceOver reads the value and "adjustable".

Docs: [Slider](https://developer.apple.com/documentation/swiftui/slider)

What the user hears with VoiceOver: "Brightness, 60 per cent, adjustable"

### Android

#### Android Views

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use SeekBar.** Use `SeekBar`; TalkBack reads "60 per cent, Brightness, slider".

Docs: [SeekBar](https://developer.android.com/reference/android/widget/SeekBar)

#### Jetpack Compose

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Use Slider.** Use `Slider`.

Docs: [Slider](https://developer.android.com/reference/kotlin/androidx/compose/material3/package-summary)

What the user hears with TalkBack: "60 per cent, Brightness, slider"

### React Native

#### React Native

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Adjustable role with a value.** Set `accessibilityRole="adjustable"`, `accessibilityValue={{ min, max, now }}` and increment and decrement actions. `role="slider"` gets no iOS trait.

Docs: [accessibilityRole](https://reactnative.dev/docs/accessibility#accessibilityrole), [accessibilityValue](https://reactnative.dev/docs/accessibility#accessibilityvalue), [role](https://reactnative.dev/docs/accessibility#role)

### Flutter

#### Flutter

**Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear.

**Set slider with a value.** Pass `slider: true`, `value:`, `onIncrease` and `onDecrease` to `Semantics`.

Docs: [SemanticsProperties.slider](https://api.flutter.dev/flutter/semantics/SemanticsProperties/slider.html), [SemanticsProperties.value](https://api.flutter.dev/flutter/semantics/SemanticsProperties/value.html), [SemanticsProperties.onIncrease](https://api.flutter.dev/flutter/semantics/SemanticsProperties/onIncrease.html), [SemanticsProperties.onDecrease](https://api.flutter.dev/flutter/semantics/SemanticsProperties/onDecrease.html), [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)

## Why

Every platform said the value, the name and either "slider" or "adjustable", with the adjust gesture. Minimum and maximum are not spoken anywhere.

## Evidence

How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.

| UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter | Overall |
| --- | --- | --- | --- | --- | --- | --- |
| Exact | Exact | Exact | Exact | Exact | Exact | **Exact** |

## Screen reader output

Verbatim from the saved runs, section 29 of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.

**Web reference** (Safari on macOS, VoiceOver, 11 Oct 2026)

```
heading level 2 29. slider
Brightness
60 Brightness slider
end of 29. slider region
```

**iOS (SwiftUI and UIKit)** (iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026)

```
29. slider, Heading.
Brightness, 60 per cent, adjustable, Swipe up or down with one finger to adjust the value.
UlKit: UlSlider
Brightness (UlKit), 60%, adjustable, Swipe up or down with one finger to adjust the value.
```

**Android (Compose and Views)** (Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026)

```
29. slider. Heading
(hint) 'Swipe up' or 'Swipe down' to adjust
60 per cent.. Brightness. Slider
(hint) 'Swipe up' or 'Swipe down' to adjust
60%. Brightness (Views). Slider
```

### Notes from listening

Earlier results by ear and from the emulator, with the device and date.

- **UIKit:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Brightness (UIKit), 60%, adjustable, Swipe up or down with one finger to adjust the value." for a `UISlider`
- **SwiftUI:** iPhone 16e, iOS 26.0, VoiceOver, 11 Oct 2026, from the Caption Panel via the in-app driver: "Brightness, 60 per cent, adjustable, Swipe up or down with one finger to adjust the value."
- **Android Views:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "60%, Brightness (Views), slider"
- **Jetpack Compose:** Pixel 9a, Android 17, TalkBack 17.0.1, 11 Oct 2026, from TalkBack's log via the walker: "60 per cent, Brightness, slider" with "Swipe up or swipe down to adjust"
- **Web:** Safari on macOS with VoiceOver, 11 Oct 2026, from VoiceOver's last phrase over AppleScript: "60 Brightness slider"

---

Sources and index: [Appt accessibility-value](https://github.com/appt-org/accessibility-code-examples/tree/main/accessibility-value), [Roles](../roles.md)
