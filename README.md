# ARIA to native mobile mapping

Web ARIA attributes mapped to their nearest equivalents in UIKit, SwiftUI, Android Views, Jetpack Compose and React Native, with a note on how much is lost on the way.

Started 23 September 2026. Built off the structure of the [Appt accessibility code examples](https://github.com/appt-org/accessibility-code-examples) repo, which is keyed by native technique rather than by ARIA attribute.

## Files

- `states-and-properties.md` - 21 ARIA states and properties (aria-expanded, aria-live, etc.)
- `roles.md` - 23 ARIA roles (button, checkbox, dialog, etc.), with a note on how each platform carries a role at all
- `TODO.md` - next steps and entries to verify

## How to read the entries

Each entry is one ARIA attribute or role. It opens with a fidelity rating and a note, then lists how the same intent is expressed on each native platform. Entries were tables until 23 September 2026; nine-column tables were unreadable in an editor.

**Appt technique** links to the folder in the Appt repo that covers the concept. Appt has UIKit, Android Views and React Native samples, and no SwiftUI or Jetpack Compose files at all. Its last commit was 7 May 2024.

**Platform lines** give the API that carries the intent, followed by a mechanism tag:

| Tag | Meaning |
| --- | --- |
| (state) | a property, trait or flag the screen reader reads |
| (action) | something the user performs |
| (value) | free text in the value or state-description slot |
| (ref) | a relationship to another element |
| (workaround) | achievable without a dedicated API |
| (none) | no equivalent |

**Fidelity** is the entry's worst case across the five platforms:

| Rating | Meaning |
| --- | --- |
| Exact | a dedicated API everywhere and the screen-reader experience matches the web |
| Partial | expressible everywhere, but at least one platform uses a value string or an action, or drops information |
| Weak | only some platforms can express it, or only by convention |
| None | carry the intent in the label or visible text |

## Caveat

Platform API entries were drafted from memory, not checked against current Apple, Google or React Native docs. The ones least certain are listed in `TODO.md` under "Verify". Appt lines need checking rather than copying: its React Native state example passes a string where the prop takes an object.

## Sources opened

- [Appt accessibility code examples](https://github.com/appt-org/accessibility-code-examples) - cloned 23 Sep 2026; 56 technique folders, 18 API-level; files for UIKit, Android Views, React Native, Flutter, Xamarin and .NET MAUI
- [Spectrum Design Data: Accessibility adapters](https://opensource.adobe.com/spectrum-design-data/spec/accessibility-adapters/) - draft spec mapping a role and intent vocabulary to ARIA, UIAccessibility and AccessibilityNodeInfo; useful for shape, some iOS entries look wrong
