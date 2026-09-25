# Annotation kit — later findings

Notes from conversations after the reference file was written (June to September 2026), rebuilt on 23 September 2026 from those conversations' summaries. Each is a conclusion reached at the time, not a re-verified fact; where something was flagged uncertain then, it still is.

## Live regions (June 2026)

- iOS has no live region. It is imperative: post an announcement when the content changes (`UIAccessibility.post(notification: .announcement, argument:)`; SwiftUI `AccessibilityNotification.Announcement`).
- iOS 17+ adds announcement priority levels (`.high`, `.default`, `.low`). That is the closest thing to `aria-live="assertive"` versus `"polite"`.
- Android has the structural equivalent: `android:accessibilityLiveRegion` on Views and `liveRegion` in Compose semantics. It mirrors the web model closely.

## Accessible name override (June 2026)

- Native platforms substitute the name declaratively (`accessibilityLabel` on iOS, `contentDescription` on Android). There is no two-part `aria-hidden` plus visually-hidden-text pattern.
- Annotate as a single "accessible name override" concept, not a hide-and-reveal composition.

## Focus after dismissing a modal, tray or popup (June 2026)

- iOS is reliable: `@AccessibilityFocusState` in SwiftUI, and the `.screenChanged` notification in UIKit.
- Android is not. Compose has no reliable programmatic accessibility-focus placement; `FocusRequester` moves input focus only.
- Recommended annotation for Android: direct developers to the platform `Dialog` / `AlertDialog` components rather than naming a focus destination the platform may not honour. Documented as a fidelity gap alongside the heading-level gap.

## `aria-describedby` on iOS (September 2026)

- No element-to-element reference exists in UIAccessibility. Three routes:
  1. `accessibilityHint` — action-oriented, read after a pause, and users can turn hints off.
  2. `AXCustomContent` / `.accessibilityCustomContent(_:_:importance:)` — the closest semantic match. Available from around iOS 14/15 (exact version to check). Importance level controls whether it is announced or only reachable through the More Content rotor.
  3. Fold the description into `accessibilityLabel` — always announced, but bloats the name.
- Recommendation for form fields: high-importance custom content for help text; label plus an `.announcement` notification for error messages.
- Caveat: `.accessibilityElement(children: .combine)` can break SwiftUI text-field editing. Test before adopting.

## A button that opens a tray (`aria-haspopup`) (September 2026)

- iOS: no public trait maps to "opens tray". Convention is button plus hint, e.g. `accessibilityHint("Opens the filter tray")`. Use `accessibilityValue` for collapsed/expanded state only when the button stays reachable after the tray opens. The "Pop Up Button" announcement is only available through system components (`UIMenu`, SwiftUI `Menu`) via a private trait.
- Android Views: `AccessibilityNodeInfoCompat.setRoleDescription(...)` gives a real custom role. `setCanOpenPopup(true)` exists but probably produces no TalkBack announcement (unverified). Use `stateDescription` and the expand/collapse semantic actions for state.
- Compose: the equivalent of `roleDescription` was flagged as uncertain and not verified.
- Annotate as a single "opens tray" concept with platform-specific mappings, and record the missing `haspopup` equivalent as a fidelity gap.

## `accessibilityViewIsModal` (earlier)

- A VoiceOver traversal-boundary defect was diagnosed that was caused by `accessibilityViewIsModal`. The details were not carried into these notes.

## Designer palette decisions (May 2026)

- Concept-first, not platform-first.
- Ordered and unordered lists are separate palette items, to surface the native parity loss.
- "Select" rather than "Combobox", for designer legibility.
- "Dialog / Modal" kept as one item.
- "Group" is a single token covering fieldset, figure and section; all resolve to "merge + label" on native.
- "Popover" rejected as a replacement for "Menu": it describes presentation, overlaps Select and Dialog, and carries conflicting meanings on iOS and in the web Popover API.
- Progress bar is one item with a determinate/indeterminate flag; read-only output, distinct from Slider and Stepper.
- Date and time pickers stay off the palette: platform components, name-only annotation.
- "Stepper / Adjustable" added as a semantic primitive.
- Menu is on the palette as a component choice. Menu trigger is a separate concern and is where has-popup and expanded/collapsed state live.
