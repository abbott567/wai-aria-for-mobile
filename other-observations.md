# Other observations

Things noticed while testing that are not about the attribute or role being tested. They are logged here so they are not lost. Nothing is changed in the apps because of them. At the end of testing, go through the list and decide what to do with each: write it up in the guide, look into it further, or drop it. The list was gone through on 23 November 2026, and each entry says what was decided.

Each one says where it was heard, what was heard, the likely cause where there is one, and where it stands. A cause marked "not confirmed" was read from code, not checked on a phone.

## React Native on the iPhone: a field is reached before its label

- **Where:** ARIA RN on the iPhone, the aria-labelledby screen, 21 November 2026. iPhone 16e, iOS 27.0.1, VoiceOver.
- **What was heard:** swiping right reached the "Postcode" text field first and the "Postcode" label after it. On screen, and in the app's code, the label comes first. Both were read correctly; only the order was back to front.
- **Likely cause, not confirmed:** the label and the field sit side by side and are centred on each other, and the field is the taller of the two. VoiceOver works down the screen from the top, and the field's top edge is higher than the label's.
- **Heard again:** on 23 November, with both fields. The "Amount" field was reached before "Amount" and "in pounds", the texts either side of it.
- **Why it matters:** a label beside a field is an ordinary layout, so a real React Native app is likely to do the same. No cure has been heard to work.
- **Recorded in:** [the test by hand](attributes/aria-labelledby/results/react-native-ios.md).
- **Where it stands:** written up on 23 November, as a note under React Native on the [aria-labelledby page](attributes/aria-labelledby/README.md#react-native). A fix is still to be found.

## Flutter on the iPhone: a double tap on a text field says very little

- **Where:** ARIA Flutter on the iPhone, the aria-labelledby screen, 21 November 2026. iPhone 16e, iOS 27.0.1, VoiceOver.
- **What was heard:** double tapping the "Postcode" field gave only "Insertion point at end". The same step in the SwiftUI, UIKit and React Native apps gave the field again with "is editing, character mode, insertion point at start, use the rotor to access misspelled words". Moving away and back then gave "Postcode, text field, is editing, insertion point at start", so the insertion point was called the end at first and the start afterwards, in an empty field. Later the same day the SwiftUI app's second field, under "Use LabeledContent", also gave only "Insertion point at end" at a double tap, so this may not be particular to Flutter. On 22 November, all three fields in the SwiftUI app gave only "Insertion point at end", including the one under "Don't: pair the label with the field", which on 21 November had given the field again in full. Later on 22 November, in the SwiftUI app's rebuilt "Amount" field, the first double tap gave the field in full, and every one after it gave only "Insertion point at end". So what is said may depend on whether a field has been opened before, not on the app. On 23 November the UIKit and React Native apps did the same, word for word: the first field opened, "Postcode", gave "In postcode, text field, is editing, insertion point at start, use the rotor to access misspelled words", and the second, "Amount", gave only "Insertion point at end". In SwiftUI, UIKit and React Native, the full announcement began with "In" before the field's name, which was not heard on 21 November. The Flutter app, tested again the same day, gave only "Insertion point at end" for "Postcode". The first double tap into "Amount" said more, but it was missed and could not be heard again.
- **Likely cause:** not looked into.
- **Recorded in:** the tests by hand for [Flutter](attributes/aria-labelledby/results/flutter-ios.md), [SwiftUI](attributes/aria-labelledby/results/swiftui.md), [UIKit](attributes/aria-labelledby/results/uikit.md) and [React Native](attributes/aria-labelledby/results/react-native-ios.md).
- **Where it stands:** dropped on 23 November. It happened in all four iPhone apps and is VoiceOver's own behaviour, which a developer cannot change.

## Flutter on the Pixel: a click at a double tap, where the other apps thud

- **Where:** ARIA Flutter on the Pixel, the aria-label screen, 20 November 2026. Pixel 9a, Android 17, TalkBack 17.1.0.
- **What was heard:** double tapping the "Search" button made a click. The same button in the Compose, Views and React Native apps made TalkBack's usual thud.
- **Likely cause, not confirmed:** the thud is TalkBack's own sound for a press, and the click is Flutter playing its own tap sound. Why TalkBack's sound is missing has not been looked into.
- **Recorded in:** [the test by hand](attributes/aria-label/results/flutter-android.md).
- **Where it stands:** dropped on 23 November. Sounds are not recorded in this guide.

## Flutter on the Pixel: the app's name is said when the keyboard opens

- **Where:** ARIA Flutter on the Pixel, the aria-labelledby screen, 21 November 2026. Pixel 9a, Android 17, TalkBack 17.1.0.
- **What was heard:** double tapping the "Postcode" field brought up the keyboard, and TalkBack said "Showing English UK qwerty, ARIA Flutter". In the Compose app the same step gave "Showing English UK qwerty" and no app name. On 23 November it happened again at the first field opened, "Postcode", but not at the second, "Amount", which gave only "Showing English UK qwerty".
- **Likely cause:** not looked into.
- **Recorded in:** [the test by hand](attributes/aria-labelledby/results/flutter-android.md).
- **Where it stands:** dropped on 23 November. It is minor, and not something a developer can act on.

## Flutter on the Pixel: the app's own words in an American accent

- **Where:** ARIA Flutter on the Pixel, the aria-label screen, 20 November 2026. Pixel 9a, Android 17, TalkBack 17.1.0, Flutter 3.50, on a phone set to British English.
- **What was heard:** the label "Search" in an American accent, then TalkBack's own words, "button, double tap to activate", in the phone's British voice. It happens on every screen of the app.
- **Likely cause:** the app does not list the languages it is written in, so Flutter treats it as American English and tells the phone so. That much was read from Flutter's own code. That TalkBack then changes voice was heard, not traced.
- **Recorded in:** [the test by hand](attributes/aria-label/results/flutter-android.md).
- **Where it stands:** the app is left as Flutter makes it (decided on 20 November). Written up on 23 November, as a warning under Flutter on the [aria-label page](attributes/aria-label/README.md#flutter), with a link to an article on why TalkBack switches accents.

## An image with a name is not called an image in Flutter, or in React Native on the iPhone

- **Where:** the aria-hidden screen, 23 November 2026. ARIA Flutter on the iPhone and the Pixel, and ARIA React Native on the iPhone. iPhone 16e, iOS 27.0.1, VoiceOver; Pixel 9a, Android 17, TalkBack 17.1.0.
- **What was heard:** a star with the name "Star" was read as "Star", with nothing after it. The same star was read as "Star, image" on the web, in SwiftUI, UIKit, Jetpack Compose and Android Views, and in React Native on the Pixel.
- **Likely cause, not confirmed:** Flutter's `Icon` and React Native's `Image` with `alt` give the screen reader a name but not the role of an image, apart from React Native on Android.
- **Why it matters:** someone using a screen reader is not told it is an image. That is about the image's role, not about hiding, so it is not on the aria-hidden page.
- **Recorded in:** the tests by hand for [Flutter on the iPhone](attributes/aria-hidden/results/flutter-ios.md), [Flutter on the Pixel](attributes/aria-hidden/results/flutter-android.md) and [React Native on the iPhone](attributes/aria-hidden/results/react-native-ios.md).
- **Where it stands:** kept for later, on 23 November. It belongs on a page for the image role, when roles come back.
