# All ARIA attributes

Every attribute the [WAI-ARIA 1.2 specification](https://www.w3.org/TR/wai-aria-1.2/#state_prop_def) defines, and where each stands in this guide. The list was read from the specification on 21 November 2026: 48 attributes.

- **Done (5):** finished to the four points of "done" in [CONTRIBUTING.md](../CONTRIBUTING.md#what-done-means-for-one-attribute).
- **Not started (43):** nothing has been written.

## Ratings by framework

The attributes that are done, with the rating for each framework. Each rating links to that framework's page for the attribute, so the guide for one framework can be read straight down its column.

| Attribute | UIKit | SwiftUI | Android Views | Jetpack Compose | React Native | Flutter |
| --- | --- | --- | --- | --- | --- | --- |
| [`aria-checked`](aria-checked/README.md) | [Similar](aria-checked/uikit/README.md) | [Similar](aria-checked/swiftui/README.md) | [Exact](aria-checked/android-views/README.md) | [Exact](aria-checked/jetpack-compose/README.md) | [Similar](aria-checked/react-native/README.md) | [Similar](aria-checked/flutter/README.md) |
| [`aria-expanded`](aria-expanded/README.md) | [Exact](aria-expanded/uikit/README.md) | [Similar](aria-expanded/swiftui/README.md) | [Exact](aria-expanded/android-views/README.md) | [Similar](aria-expanded/jetpack-compose/README.md) | [Workaround](aria-expanded/react-native/README.md) | [Workaround](aria-expanded/flutter/README.md) |
| [`aria-hidden`](aria-hidden/README.md) | [Exact](aria-hidden/uikit/README.md) | [Exact](aria-hidden/swiftui/README.md) | [Exact](aria-hidden/android-views/README.md) | [Exact](aria-hidden/jetpack-compose/README.md) | [Exact](aria-hidden/react-native/README.md) | [Exact](aria-hidden/flutter/README.md) |
| [`aria-label`](aria-label/README.md) | [Exact](aria-label/uikit/README.md) | [Exact](aria-label/swiftui/README.md) | [Exact](aria-label/android-views/README.md) | [Exact](aria-label/jetpack-compose/README.md) | [Exact](aria-label/react-native/README.md) | [Exact](aria-label/flutter/README.md) |
| [`aria-labelledby`](aria-labelledby/README.md) | [Workaround](aria-labelledby/uikit/README.md) | [Workaround](aria-labelledby/swiftui/README.md) | [Exact](aria-labelledby/android-views/README.md) | [Workaround](aria-labelledby/jetpack-compose/README.md) | [Workaround](aria-labelledby/react-native/README.md) | [Workaround](aria-labelledby/flutter/README.md) |

What each rating means is in the [README](../README.md#the-four-ratings).

## Every attribute

| Attribute | Status | Where |
| --- | --- | --- |
| `aria-activedescendant` | Not started |  |
| `aria-atomic` | Not started |  |
| `aria-autocomplete` | Not started |  |
| `aria-busy` | Not started |  |
| `aria-checked` | Done | [aria-checked/](aria-checked/README.md) |
| `aria-colcount` | Not started |  |
| `aria-colindex` | Not started |  |
| `aria-colspan` | Not started |  |
| `aria-controls` | Not started |  |
| `aria-current` | Not started |  |
| `aria-describedby` | Not started |  |
| `aria-details` | Not started |  |
| `aria-disabled` | Not started |  |
| `aria-dropeffect` | Not started | Deprecated in the specification |
| `aria-errormessage` | Not started |  |
| `aria-expanded` | Done | [aria-expanded/](aria-expanded/README.md) |
| `aria-flowto` | Not started |  |
| `aria-grabbed` | Not started | Deprecated in the specification |
| `aria-haspopup` | Not started |  |
| `aria-hidden` | Done | [aria-hidden/](aria-hidden/README.md) |
| `aria-invalid` | Not started |  |
| `aria-keyshortcuts` | Not started |  |
| `aria-label` | Done | [aria-label/](aria-label/README.md) |
| `aria-labelledby` | Done | [aria-labelledby/](aria-labelledby/README.md) |
| `aria-level` | Not started |  |
| `aria-live` | Not started |  |
| `aria-modal` | Not started |  |
| `aria-multiline` | Not started |  |
| `aria-multiselectable` | Not started |  |
| `aria-orientation` | Not started |  |
| `aria-owns` | Not started |  |
| `aria-placeholder` | Not started |  |
| `aria-posinset` | Not started |  |
| `aria-pressed` | Not started |  |
| `aria-readonly` | Not started |  |
| `aria-relevant` | Not started |  |
| `aria-required` | Not started |  |
| `aria-roledescription` | Not started |  |
| `aria-rowcount` | Not started |  |
| `aria-rowindex` | Not started |  |
| `aria-rowspan` | Not started |  |
| `aria-selected` | Not started |  |
| `aria-setsize` | Not started |  |
| `aria-sort` | Not started |  |
| `aria-valuemax` | Not started |  |
| `aria-valuemin` | Not started |  |
| `aria-valuenow` | Not started |  |
| `aria-valuetext` | Not started |  |

## The order of work

1. `aria-label`, done on 22 November 2026
2. `aria-labelledby`, done on 23 November 2026
3. `aria-hidden`, done on 23 November 2026
4. `aria-checked`, done on 23 November 2026
5. `aria-expanded`, done on 23 November 2026

What comes next is in [TODO.md](../TODO.md).

## Roles

Roles are not covered yet. The guide covers attributes only. [TODO.md](../TODO.md) lists every role.
