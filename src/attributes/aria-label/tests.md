## Mobile

1. Swipe right through everything that makes up each element
2. Double tap each example and wait three seconds

## Web

1. Move right through everything that makes up each element
2. Press the space bar on each example and wait three seconds

## Notes

Every app has the same two examples:

1. An icon with no text: "Search", a button with an icon and no text.
2. Visible text replaced: "Close", a button with an "X" character as text.

Every test covers every example, in the order they are on the screen, with each example under its caption.

In test 1, listen for whether "X", or any similar word for it, is incorrectly announced. For example, "ex", "times" or "multiplication". The button should only announce "Close".

Neither button in the example apps is wired up to do anything when pressed, so test 2 shows what the screen readers announce by default when pressed.

The Jetpack Compose app has a third example, under a caption that starts "Don't". It is a mistake shown on purpose, so that what goes wrong can be heard. It is last on the screen, so it is last in every test.
