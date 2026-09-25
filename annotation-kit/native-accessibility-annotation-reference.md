# Native Accessibility Annotation Reference

Companion to the web (HTML tag / ARIA role) annotation list, covering **iOS (SwiftUI)** and **Android (Jetpack Compose)**. Modern platforms only; UIKit and Android Views are mentioned in passing.

> **Provenance.** Originally drafted in May 2026 and rebuilt here on 23 September 2026 from that conversation. The base lists, the structural elements section and the cross-reference additions are verbatim. The "Two gaps worth knowing" note and the heading and link row corrections were described in that conversation's summary rather than recovered word for word, so they are rewritten to the same effect. Nothing here has been re-verified against current platform docs.

## Read this first — the model is different from web

On the web you have a single `role` token per element, plus separate states/properties (`aria-*`). Native platforms don't work that way:

- **iOS / SwiftUI has no "role".** It has **traits** — an element carries a *set* of them, and they mix type, state, and behaviour together (`.isButton`, `.isSelected`, `.isHeader`). For annotation purposes, the *type-conveying* traits are your role equivalents; the rest are state/property equivalents.
- **Android / Compose has a real but tiny `Role` enum** — only **7 values**. Almost everything else (heading, link, list, live region, expanded/collapsed, etc.) is expressed through *other* semantics properties, **not** through `Role`. So the annotation vocabulary is `Role` **plus** a set of semantics properties.

Practical consequence for annotations: where your web list has one column, each native platform really needs **two** — a *type* token and a set of *state/property* tokens. The lists below are split that way. Empty-feeling areas (e.g. Compose has no `Role.Link`) are themselves useful annotation facts — they tell the developer the meaning has to be carried another way.

## Two gaps worth knowing

- **Heading levels.** iOS has them: `.accessibilityHeading(.h1)` through `.h6` alongside the boolean `.isHeader` trait. Android does not: Compose `heading()` is boolean only, so a heading hierarchy annotated for iOS is informational only on Android. TalkBack users do not get the h1/h2/h3 structure the web annotation implies. This is the more consequential gap for WCAG work.
- **Links.** iOS has the `.isLink` trait. Android has no `Role.Link`; inline links go through `LinkAnnotation` in an `AnnotatedString`. Never annotate an Android link as `Role.Button`.

---

# iOS — SwiftUI

Applied with `.accessibilityAddTraits(_:)` / `.accessibilityRemoveTraits(_:)`, plus dedicated modifiers (`.accessibilityLabel`, `.accessibilityValue`, `.accessibilityHint`, `.accessibilityHidden`, etc.). Standard SwiftUI controls (`Button`, `Toggle`, `TextField`…) carry sensible default traits, so you usually only annotate **custom** controls or **state** that the framework can't infer.

## Type traits (role equivalents)

| Annotation concept | SwiftUI trait | Notes |
|---|---|---|
| Button | `.isButton` | Default on `Button`. Add to custom tappable views. |
| Link | `.isLink` | Navigates rather than acts in place. |
| Heading | `.isHeader` + `.accessibilityHeading(.h1…h6)` | `.isHeader` marks the heading; `.accessibilityHeading()` sets the level (`AccessibilityHeadingLevel`: `.h1` to `.h6`, or `.unspecified`). Supports heading rotor navigation. |
| Image | `.isImage` | Default on `Image`; decorative images should instead be hidden. |
| Static text | `.isStaticText` | Non-interactive text content. |
| Search field | `.isSearchField` | A text field whose purpose is search. |
| Tab | `.isTabBar` (container) | SwiftUI infers tabs from `TabView`; annotate custom tab strips. |
| Adjustable (slider/stepper) | `.isAdjustable` | Element whose value changes by increment/decrement (swipe up/down in VoiceOver). |
| Toggle / switch | *(no dedicated trait)* | `Toggle` is announced via its value/state, not a "switch" trait. Annotate as a control with on/off value. |
| Summary element | `.isSummaryElement` | The element VoiceOver reads first as a screen summary. |
| Plays sound on activation | `.startsMediaSession` | Stops VoiceOver speech on activate (e.g. record/play). |
| Allows direct interaction | `.allowsDirectInteraction` | Bypasses VoiceOver gestures (e.g. a piano keyboard). |
| Causes page turn | `.causesPageTurn` | Triggers a scroll/page turn when read to the end. |
| Modal | `.isModal` | VoiceOver ignores sibling elements outside this view. |

## State / property equivalents

| Annotation concept | SwiftUI mechanism |
|---|---|
| Accessible name | `.accessibilityLabel(_:)` |
| Value (e.g. slider/toggle state) | `.accessibilityValue(_:)` |
| Help/description | `.accessibilityHint(_:)` |
| Selected | `.accessibilityAddTraits(.isSelected)` |
| Disabled / not enabled | `.disabled(true)` (reflected automatically) |
| Hidden from AT | `.accessibilityHidden(true)` |
| Updates frequently | `.accessibilityAddTraits(.updatesFrequently)` |
| Grouping children as one element | `.accessibilityElement(children: .combine / .ignore)` |
| Reading/sort order | `.accessibilitySortPriority(_:)` |
| Custom actions | `.accessibilityAction(_:)` / `.accessibilityActions { }` |
| Live announcement | `AccessibilityNotification.Announcement(...).post()` |

> **UIKit note:** if you ever annotate legacy screens, the same concepts exist as `UIAccessibilityTraits` (`.button`, `.header`, `.link`, `.adjustable`, `.image`, `.selected`, `.notEnabled`, `.updatesFrequently`…). The set differs slightly — e.g. UIKit's `accessibilityViewIsModal` becomes the `.isModal` trait in SwiftUI.

---

# Android — Jetpack Compose

Applied with `Modifier.semantics { }` (or `Modifier.clearAndSetSemantics { }`). Material components set their own semantics by default; annotate **custom** components and anything where meaning isn't inferable.

## `Role` enum — the *complete* set (only these 7 exist)

| Annotation concept | Compose `Role` |
|---|---|
| Button | `Role.Button` |
| Checkbox | `Role.Checkbox` |
| Switch | `Role.Switch` |
| Radio button | `Role.RadioButton` |
| Tab | `Role.Tab` |
| Image | `Role.Image` |
| Dropdown list | `Role.DropdownList` |

Set via `Modifier.semantics { role = Role.Button }`, or through the `role` parameter on interaction modifiers (`Modifier.clickable(role = …)`, `Modifier.selectable(role = …)`, `Modifier.toggleable(role = …)`).

## Everything else is a semantics property (NOT a Role)

These are the concepts you'd expect to be "roles" coming from ARIA, but in Compose they're separate properties:

| Annotation concept | Compose semantics |
|---|---|
| Heading | `Modifier.semantics { heading() }` — **boolean, no level** |
| Link (inline text) | `LinkAnnotation` within `AnnotatedString` — **do not annotate as `Role.Button`** |
| Accessible name | `contentDescription = "…"` (or `text` for text nodes) |
| State description (e.g. "On"/"Off") | `stateDescription = "…"` |
| Value / progress | `progressBarRangeInfo = ProgressBarRangeInfo(...)` |
| Selected | `selected = true` |
| Toggle on/off state | `toggleableState = ToggleableState.On/Off/Indeterminate` |
| Disabled | `disabled()` |
| Live region (polite/assertive) | `liveRegion = LiveRegionMode.Polite / .Assertive` |
| Expanded / collapsed | `expand()` / `collapse()` actions + state |
| Hidden from AT | `Modifier.clearAndSetSemantics { }` (clears) / `invisibleToUser()` |
| Error state | `error("message")` |
| Password field | `password()` |
| Edit / text field | `editableText`, `setText` action |
| Group / merge children | `Modifier.semantics(mergeDescendants = true) { }` |
| Collection (list/grid) | `collectionInfo = CollectionInfo(...)` |
| Collection item | `collectionItemInfo = CollectionItemInfo(...)` |
| Reading / traversal order | `isTraversalGroup = true` + `traversalIndex` |
| Custom actions | `customActions = listOf(CustomAccessibilityAction(...))` |
| Live announcement | `view.announceForAccessibility(...)` (host view) |

---

# Structural elements — where the gaps get wide

These are the elements where HTML's semantics are richest and the native platforms are thinnest. The headline fact: **on Android, list / grid / table are all the same primitive** (`CollectionInfo`), and on **both** platforms several HTML structures (table, figure, fieldset, definition list) have **no semantic equivalent at all** — you reproduce the *effect* by grouping and labelling, not by a role.

| HTML concept | SwiftUI | Compose | Honest annotation note |
|---|---|---|---|
| **Text input** | `TextField` (default semantics); custom: ensure label/value/hint | `TextField`/`OutlinedTextField` (default); manual: `editableText` + `setText` action | Closest to a clean 1:1. Annotate as text field with label. |
| **Textarea (multiline)** | `TextField(axis: .vertical)` / `TextEditor` | `TextField(singleLine = false)` | **No separate role** — same text-field semantics, multiline config. Annotate "text field, multiline." |
| **Table** | *No SwiftUI table a11y role.* Group + label cells manually | `CollectionInfo(rowCount, columnCount)` on container + `CollectionItemInfo(rowIndex, columnIndex)` per cell | **No real table semantics on either.** Row/column position is conveyable; **cell↔header association (`<th scope>`) is NOT.** Flag this — it's a genuine parity loss. |
| **Figure + caption** | `accessibilityElement(children: .combine)` over image + caption | `Modifier.semantics(mergeDescendants = true)` over image + caption | **No figure/figcaption role on either.** Group them so they read as one node; the association is implicit, not semantic. |
| **`<ul>` / `<ol>`** | `List` or grouped elements | `LazyColumn`/`LazyRow` (auto) or manual `CollectionInfo` | **No ordered-vs-unordered distinction** — both collapse to "collection." Ordinal ("3 of 10") comes from indices, not a list type. |
| **`<li>` list item** | Element within `List`; no "listitem" trait | `CollectionItemInfo(rowIndex, …)` per item, usually `mergeDescendants = true` | No dedicated list-item role; position is the index. |
| **`<fieldset>` / `<legend>`** | `accessibilityElement(children: .contain)` + label on container | `Modifier.semantics(mergeDescendants = true)` + `contentDescription`; `selectableGroup()` for radio groups | **No fieldset/legend equivalent.** The legend↔group association is not reproduced — you label the group manually. |
| **`<dl>` / `<dt>` / `<dd>`** | Plain text; group each term+description pair | Plain text; group each term+description pair | **No equivalent at all** — weakest mapping of the set. No term/description pairing semantics; group pairs so they read together. |
| **Dialog / modal** | `.isModal` trait (VoiceOver ignores outside elements) | `Dialog` composable behaviour + `paneTitle` + `isTraversalGroup` | **No `Role.Dialog`.** Modality is behavioural, not a role. Annotate the modal behaviour + an accessible title. |

### The pattern to bake into annotations

For most of these, the native answer is **"group + label,"** not **"assign a role."** Where your web annotation says `<table>` or `<fieldset>` or `<dl>`, the native annotation should describe (a) what to group as a single accessible unit and (b) what label that unit carries — because no role token exists to carry the meaning. The two parity losses worth calling out explicitly wherever they occur:

- **Tables:** row/column indices yes, **header association no** (affects WCAG 1.3.1).
- **Ordered lists:** no "ordered" semantic — sequence is conveyed only by reading order and indices.

---

# Quick cross-reference (concept → platform token)

| Concept | Web (yours) | SwiftUI | Compose |
|---|---|---|---|
| Button | `<button>` / `role=button` | `.isButton` | `Role.Button` |
| Link | `<a href>` / `role=link` | `.isLink` | `LinkAnnotation` (not a button) |
| Heading | `<h1–6>` / `role=heading` | `.isHeader` + levels | `heading()` (no level) |
| Image | `<img>` / `role=img` | `.isImage` | `Role.Image` |
| Checkbox | `role=checkbox` | trait set + value | `Role.Checkbox` |
| Radio | `role=radio` | trait set + `.isSelected` | `Role.RadioButton` |
| Switch | `role=switch` | value/state | `Role.Switch` |
| Tab | `role=tab` | `.isTabBar` (container) | `Role.Tab` |
| Slider | `role=slider` | `.isAdjustable` | `progressBarRangeInfo` |
| Combobox/select | `role=combobox` | trait set | `Role.DropdownList` |
| Search field | `role=searchbox` | `.isSearchField` | text field + `contentDescription` |
| List | `role=list` | grouping | `collectionInfo` |
| Text input | `<input>` / `role=textbox` | `TextField` | `TextField` / `editableText` |
| Table | `<table>` / `role=table` | *(no role; group cells)* | `collectionInfo` (no header assoc.) |
| Dialog | `<dialog>` / `role=dialog` | `.isModal` | `Dialog` + `paneTitle` (no role) |
| Figure | `<figure>` | `children: .combine` | `mergeDescendants` (no role) |
| Fieldset | `<fieldset>`/`<legend>` | `children: .contain` + label | `mergeDescendants` + desc. (no role) |
| Definition list | `<dl>`/`<dt>`/`<dd>` | *(no equivalent)* | *(no equivalent)* |
| Live region | `aria-live` | `.updatesFrequently` / announce | `liveRegion` |
| Selected | `aria-selected` | `.isSelected` | `selected = true` |
| Disabled | `aria-disabled` | `.disabled` | `disabled()` |
| Expanded | `aria-expanded` | *(no direct trait)* | `expand()`/`collapse()` |
| Hidden | `aria-hidden` | `.accessibilityHidden` | `clearAndSetSemantics` |

The blank/awkward cells are the honest part: there's no `aria-expanded` trait in SwiftUI, no `Role.Link`/`Role.Heading`/`Role.Slider` in Compose, no heading levels on Android at all, and iOS folds type+state into one trait set. Worth flagging those in annotations rather than implying a clean equivalent exists.
