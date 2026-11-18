# Annotation kit notes

Two files rebuilt on 23 September 2026 from earlier conversations, and merged into the main entries on 25 September 2026. They are kept here as a source. Nothing in them was re-verified against platform docs when written.

- `native-accessibility-annotation-reference.md` - SwiftUI traits, Compose `Role` and semantics, structural elements, cross-reference (May 2026)
- `later-findings.md` - live regions, name override, focus after a modal closes, `aria-describedby` on iOS, `aria-haspopup`, palette decisions (June to September 2026)

## Superseded by the Appt pass of 23 September 2026

Read these parts with the correction in mind. The main entries carry the newer version.

- **Compose `Role` count.** The reference says seven values. Appt's current sample lists eight, adding `ValuePicker`. Whether `Carousel` exists is still open.
- **Compose hidden modifier.** The reference uses `invisibleToUser()`. It has been renamed `hideFromAccessibility()`.
- **Compose live announcement.** The reference gives `view.announceForAccessibility()` on the host view. The main entry uses `liveRegion` semantics, with Appt's note that a `text` change alone does not fire it.

## Not merged

- **Designer palette decisions** in `later-findings.md`. They are about the annotation vocabulary shown to designers, not the platform mapping, and stay here for reference.
- **The `accessibilityViewIsModal` traversal defect.** The notes say the details were not carried over, so there is nothing to merge.
