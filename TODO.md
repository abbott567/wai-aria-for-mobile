# TODO

## Next steps

- [ ] Roles table: fill `roles.md` (`role` values to UIKit traits, SwiftUI traits, Android roles and `Role` in Compose, RN `accessibilityRole`)
- [ ] Fill the SwiftUI and Compose columns from the annotation kit notes, which cover cases Appt does not
- [ ] Work through the verify list below
- [ ] Decide whether Flutter gets a column
- [ ] Decide whether the tables become a data file (JSON or YAML) for a build, once the content settles

## Verify

Cells drafted from memory. Check against current platform docs before trusting.

- [ ] React Native: how `accessibilityState.expanded` and `busy` are surfaced on iOS, given UIKit has no trait for either
- [ ] React Native: whether an error-message prop exists on `TextInput`, and on which platforms
- [ ] Jetpack Compose: whether `invisibleToUser()` has been replaced by `hideFromAccessibility()` in current releases
- [ ] Jetpack Compose: whether any labelled-by or described-by relationship exists (believed not)
- [ ] Jetpack Compose: which `Role` a toggle button should use with `Modifier.toggleable()`
- [ ] SwiftUI: whether there is an accessibility-only disabled trait, separate from `.disabled()`
- [ ] SwiftUI: whether any modal modifier exists, or whether presentation is the only route
- [ ] SwiftUI: whether `.accessibilityLabeledPair()` is a fair equivalent for `aria-labelledby` or only groups a label with its content
- [ ] Android Views: minimum API levels for `setRoleDescription()`, `setError()` and `setContentInvalid()`
- [ ] iOS: `.toggleButton` (UIKit) and `.isToggle` (SwiftUI) both arrived in iOS 17; confirm
- [ ] Appt: its React Native state example passes a string where the prop takes an object, so Appt cells need checking rather than copying

## Open question

- [ ] One fidelity rating per row (worst case across platforms, as now) or one per platform?
