# All ARIA attributes

Every attribute the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#state_prop_def) defines, and where each stands in this guide. The list was read from the specification on 21 November 2026: 48 attributes.

- **Done (4):** finished to the four points of "done" in the [README](../README.md#what-done-means-for-one-attribute).
- **Archived draft (26):** there is an earlier page for it in the archive, written before the guide was reset on 21 November 2026. Treat it as an unverified draft. Each comes back one at a time, starting with its values.
- **Not started (18):** nothing has been written.

## Ratings by framework

The attributes that are done, with the rating for each framework. Each rating links to that framework's page for the attribute, so the guide for one framework can be read straight down its column.

| Attribute | UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- | --- |
| [`aria-checked`](aria-checked/README.md) | [Similar](aria-checked/uikit/README.md) | [Similar](aria-checked/swiftui/README.md) | [Exact](aria-checked/android-views/README.md) | [Exact](aria-checked/jetpack-compose/README.md) | [Similar](aria-checked/react-native/README.md) | [Similar](aria-checked/flutter/README.md) |
| [`aria-hidden`](aria-hidden/README.md) | [Exact](aria-hidden/uikit/README.md) | [Exact](aria-hidden/swiftui/README.md) | [Exact](aria-hidden/android-views/README.md) | [Exact](aria-hidden/jetpack-compose/README.md) | [Exact](aria-hidden/react-native/README.md) | [Exact](aria-hidden/flutter/README.md) |
| [`aria-label`](aria-label/README.md) | [Exact](aria-label/uikit/README.md) | [Exact](aria-label/swiftui/README.md) | [Exact](aria-label/android-views/README.md) | [Exact](aria-label/jetpack-compose/README.md) | [Exact](aria-label/react-native/README.md) | [Exact](aria-label/flutter/README.md) |
| [`aria-labelledby`](aria-labelledby/README.md) | [Workaround](aria-labelledby/uikit/README.md) | [Workaround](aria-labelledby/swiftui/README.md) | [Exact](aria-labelledby/android-views/README.md) | [Workaround](aria-labelledby/jetpack-compose/README.md) | [Workaround](aria-labelledby/react-native/README.md) | [Workaround](aria-labelledby/flutter/README.md) |

What each rating means is in the [README](../README.md#the-four-ratings).

## Every attribute

| Attribute | Status | Where |
| --- | --- | --- |
| `aria-activedescendant` | Not started |  |
| `aria-atomic` | Archived draft | part of the [old aria-live page](../archive/before-reset/dist/attributes/aria-live.md) |
| `aria-autocomplete` | Not started |  |
| `aria-busy` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-busy.md) |
| `aria-checked` | Done | [aria-checked/](aria-checked/README.md) |
| `aria-colcount` | Not started |  |
| `aria-colindex` | Not started |  |
| `aria-colspan` | Not started |  |
| `aria-controls` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-controls.md) |
| `aria-current` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-current.md) |
| `aria-describedby` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-describedby.md) |
| `aria-details` | Not started |  |
| `aria-disabled` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-disabled.md) |
| `aria-dropeffect` | Not started | Deprecated in the specification |
| `aria-errormessage` | Archived draft | part of the [old aria-invalid page](../archive/before-reset/dist/attributes/aria-invalid.md) |
| `aria-expanded` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-expanded.md) |
| `aria-flowto` | Archived draft | part of the [old aria-controls page](../archive/before-reset/dist/attributes/aria-controls.md) |
| `aria-grabbed` | Not started | Deprecated in the specification |
| `aria-haspopup` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-haspopup.md) |
| `aria-hidden` | Done | [aria-hidden/](aria-hidden/README.md) |
| `aria-invalid` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-invalid.md) |
| `aria-keyshortcuts` | Not started |  |
| `aria-label` | Done | [aria-label/](aria-label/README.md) |
| `aria-labelledby` | Done | [aria-labelledby/](aria-labelledby/README.md) |
| `aria-level` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-level.md) |
| `aria-live` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-live.md) |
| `aria-modal` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-modal.md) |
| `aria-multiline` | Not started |  |
| `aria-multiselectable` | Not started |  |
| `aria-orientation` | Not started |  |
| `aria-owns` | Archived draft | part of the [old aria-controls page](../archive/before-reset/dist/attributes/aria-controls.md) |
| `aria-placeholder` | Not started |  |
| `aria-posinset` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-posinset.md) |
| `aria-pressed` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-pressed.md) |
| `aria-readonly` | Not started |  |
| `aria-relevant` | Archived draft | part of the [old aria-live page](../archive/before-reset/dist/attributes/aria-live.md) |
| `aria-required` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-required.md) |
| `aria-roledescription` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-roledescription.md) |
| `aria-rowcount` | Not started |  |
| `aria-rowindex` | Not started |  |
| `aria-rowspan` | Not started |  |
| `aria-selected` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-selected.md) |
| `aria-setsize` | Archived draft | part of the [old aria-posinset page](../archive/before-reset/dist/attributes/aria-posinset.md) |
| `aria-sort` | Not started |  |
| `aria-valuemax` | Archived draft | part of the [old aria-valuenow page](../archive/before-reset/dist/attributes/aria-valuenow.md) |
| `aria-valuemin` | Archived draft | part of the [old aria-valuenow page](../archive/before-reset/dist/attributes/aria-valuenow.md) |
| `aria-valuenow` | Archived draft | [old page](../archive/before-reset/dist/attributes/aria-valuenow.md) |
| `aria-valuetext` | Archived draft | part of the [old aria-valuenow page](../archive/before-reset/dist/attributes/aria-valuenow.md) |

## The order of work

1. `aria-label`, done on 22 November 2026
2. `aria-labelledby`, done on 23 November 2026
3. `aria-hidden`, done on 23 November 2026
4. `aria-checked`, done on 23 November 2026

All four were done on 23 November 2026. Which attribute comes next is still to be decided.

## Roles

Roles are out of scope for now. The guide covers attributes only. Twenty-three earlier role pages are kept in the archive, under [archive/before-reset/dist/roles/](../archive/before-reset/dist/roles/), as unverified drafts.
