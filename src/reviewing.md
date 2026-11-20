# Reviewing by ear

The machine recordings cover what every component says when it gets focus, what the app announces after a control is pressed, and how the control reads afterwards. What is left needs a finger on the glass and an ear: what the screen reader itself says at the moment of a real double tap, such as "Expanded" or "ticked", and anything a recording could have missed.

What is left to do is in [STATUS.md](STATUS.md). Take its lists from the top. This page is how to do a review and how to report it.

## Set up once

- **Each phone has four test apps, one per framework.** On the iPhone: "ARIA SwiftUI", "ARIA UIKit", "ARIA RN" and "ARIA Flutter". On the Pixel: "ARIA Compose", "ARIA Views", "ARIA RN" and "ARIA Flutter". Every name starts with "ARIA" so that they sit together in an alphabetical list, and each has a lettered icon. On the Pixel, new apps appear in the full app list, not on the home screen. If one is missing, or the iPhone says an app is no longer available, ask Claude to rebuild and reinstall it. iPhone apps stop opening seven days after they were installed, so expect to ask at the start of each testing week.
- **Every screen has a Guidance button at the top.** It opens that entry's documentation for that framework: what the machine recorded on this screen, then what the page tells a developer to build. A recording is of what the components on the screen announce and nothing else: it leaves out the bar at the top, with the title, Back and Guidance. A line starting with `#` is the caption above an example, kept to name it. Use it to compare what you hear with what the page claims, without the Mac. Its last line is a version code; if it differs from the one in [STATUS.md](STATUS.md), the app is behind the pages and needs rebuilding.
- **The iPhone can hold only three of its four at once.** Apple allows three apps from a free developer account. SwiftUI and UIKit stay put, and the React Native and Flutter apps take turns. Ask Claude to swap them, or run `python3 src/apps/install.py ios rn` or `ios flutter`. The Pixel holds all four.
- **Mac:** open `src/apps/web/index.html` in Safari. This is the web reference, with the same 44 entries as the two apps.
- **Turn on the on-screen captions** so you can copy words exactly instead of remembering them:
  - iPhone: Settings, Accessibility, VoiceOver, Caption Panel.
  - Pixel: Settings, Accessibility, TalkBack, Settings, Advanced settings, Developer settings, Display speech output.
  - Mac: VoiceOver Utility, Visuals, Caption panel.
- **Leave verbosity, hints and the voice at their defaults.** The recordings were made at defaults, so anything you change makes the comparison unfair.
- **Know the four ratings.** Each framework on an entry page carries one, and your job is to say whether it is true of what you hear. The full definitions are in the [README](../README.md#the-four-ratings).
  - **Exact:** there is a dedicated API, and the user hears what a web screen reader user would hear. Role and state are both spoken, and a change is announced.
  - **Similar:** it can be done, but the screen reader says it differently. The state is spoken as a value or offered as an action, or part of the information is lost.
  - **Workaround:** there is no API for this. The meaning is carried another way, such as in the label, the hint or the reading order.
  - **None:** nothing carries this.

## Finding your way around the apps

- **Every app opens on the same list of 44 names**, under two headings: States and properties, and Roles. They are in the same order as the [index](../dist/index.md).
- **Each entry has its own screen.** Its title is the entry's name, such as "aria-live". A Back button at the top left returns to the list.
- **Everything on a screen is built with that app's framework.** There are no framework headings inside the apps. To compare SwiftUI with UIKit, open the same entry in each app.
- **A caption above a component says which option it is**, where the entry page gives a framework more than one option. For example "Hint only" or "Custom content". Each caption matches one option paragraph on the entry page.
- **The web reference works the same way**: a list of entries, and one entry on screen at a time.

## Gestures you will need

- **VoiceOver on the iPhone:** swipe right for the next element. Double tap to activate. Swipe up or down on a slider or stepper to change its value. Swipe down once on a focused element to hear any custom content it carries. Three-finger swipe up scrolls. A two-finger Z scrub goes back, and closes a sheet or alert.
- **TalkBack on the Pixel:** swipe right for the next element. Double tap to activate. Swipe up or down on a slider to change its value. Two-finger swipe up scrolls. Swipe down then left goes back and closes dialogs.
- **VoiceOver on the Mac:** VO plus right arrow for the next element. VO plus space to activate. VO plus Command plus H for the next heading.

After any double tap, keep your finger off the screen for three seconds before you swipe. Change announcements can arrive late.

## The loop, for each entry on each device

1. Read the entry page. Note the "In short" line. Under "What to ask for", find the framework you are about to test and note its rating and its option paragraphs.
2. Open the entry in that framework's app. Swipe right through every element on the screen.
3. For every element, write down exactly what was spoken on focus.
4. If the element changes something when pressed, double tap it, wait three seconds, and write down what was spoken. Then swipe away and back and write down how it reads now. Put a toggle back the way you found it.
5. For a slider, stepper or number picker, swipe up once and write down what was spoken. Note whether a minimum or maximum was ever mentioned.
6. Compare against the page with three questions:
   - **Quote.** Does the "What the user hears" line say what you heard, in the same order? A single word the screen reader chooses, such as "tick box" against "checkbox", does not count. A missing state, a missing role or a different order does.
   - **Rating.** Is the rating true of what you heard? The commonest mistakes are a cell rated Exact where the state was never spoken, and a cell rated Similar where the state was in fact spoken as a proper state.
   - **Option.** Does the paragraph for that option describe what the component did? If the component follows the paragraph and the result is bad, the paragraph is wrong. If the component does not follow the paragraph, the component is wrong and should be rebuilt.
7. Give the cell one verdict: stands, rating wrong, quote wrong, option wrong, component broken, or option missing from the page.

## What to report

One line per component per step. Give the entry's name, the framework, the phone if the framework is React Native or Flutter, the component's label, its caption if it has one, the step, the words as the caption panel showed them, and your verdict. Say "nothing" when nothing was spoken. Say how long you waited if you waited.

```
aria-modal UIKit "Delete item": after double tap: "Delete this item? alert". Swiped on: "Cancel, button". Verdict: stands
aria-checked Views "Agree to terms" (Custom view): on focus: "not ticked, Agree to terms, tick box". After double tap: "ticked". Verdict: stands
spinbutton UIKit "Quantity": on focus: "Quantity, 2, Increment, button". Next element: "Decrement, button". Swipe up: nothing. Verdict: rating wrong, propose Workaround; two buttons is not an adjustable element
aria-describedby UIKit "Open report" (Custom content): on focus: "Open report, button". Swipe down: "Note, Opens in a new window". Verdict: quote wrong, the hint arrives only on swipe down
aria-live Flutter iPhone "Add item": after double tap: "1 items in basket". Verdict: stands
```

Rules that make the report usable:

- Quote the words, do not paraphrase. Keep the screen reader's punctuation and capitalisation as the caption shows them.
- Name the entry, the framework and the label, so the line can be matched to the code and to the option paragraph.
- Separate "on focus", "after double tap", "swiped on" and "swipe up" into their own clauses, because the page quotes them separately.
- Where you propose a rating, use the four words: Exact, Similar, Workaround, None.
- Send a batch per entry or per device, whichever is less typing. Partial batches are fine.

The minimum useful line, when you are short of time, is `<entry> <framework> <label>: stands` or `<entry> <framework> <label>: wrong, heard "<words>"`.

## What happens to each report

For each report, Claude saves a test by hand as `manual.txt`, or a single observation as a note in `notes.yaml`, in that framework's `evidence` folder for the entry, marks the cell reviewed in its `data.yaml`, changes the rating where you say it is wrong, corrects the option paragraph where you say the option is wrong, and rebuilds the pages. Where you say a component is broken, Claude fixes the app, reinstalls it, and puts the cell back under "Next" in [STATUS.md](STATUS.md) with what to listen for.

After each batch, check:

- The entry page under `dist/attributes/` or `dist/roles/`: the rating under the framework heading, the "What the user hears" line, and the latest result under Evidence all say what you reported.
- The evidence page under `dist/evidence/`: your words are at the top of the listening log, with the device, the date and "by ear".
- [STATUS.md](STATUS.md): the cell has moved to Reviewed, or sits under "Next" if it needs another listen.
- [TODO.md](../TODO.md): the item is ticked or gone, and anything new that needs a listen has been added.
