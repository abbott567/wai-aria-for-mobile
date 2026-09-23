# TODO

## Next steps

- [x] Roles table: fill `roles.md` (`role` values to UIKit traits, SwiftUI traits, Android roles and `Role` in Compose, RN `accessibilityRole`) - done 23 Sep 2026, drafted from memory
- [ ] Fill the SwiftUI and Compose lines from the annotation kit notes, which cover cases Appt does not
- [ ] Work through the verify list below
- [ ] Decide whether Flutter gets a line
- [ ] Decide whether the entries become a data file (JSON or YAML) for a build, once the content settles. Converted from tables to sections on 23 Sep 2026 for readability; YAML is the next step if a build is wanted

## Verify

Entries drafted from memory. Check against current platform docs before trusting.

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
- [ ] Appt: its React Native state example passes a string where the prop takes an object, so Appt lines need checking rather than copying

Roles (`roles.md`):

- [ ] Jetpack Compose: which `Role` values exist now (`DropdownList`, `ValuePicker`, `Carousel` believed added after the original six) and which release added each
- [ ] Jetpack Compose: whether `DropdownMenu` / `DropdownMenuItem` set any role, and whether `Tab` sets `Role.Tab`
- [ ] React Native: full value lists for `role` and `accessibilityRole`; which of `listitem`, `tabpanel`, `separator`, `row`, `cell`, `group` each accepts
- [ ] React Native: what `role="grid"`, `"row"`, `"cell"` and the landmark roles do on iOS (believed nothing)
- [ ] React Native: whether `accessibilityRole="alert"` is the right pair for `role="dialog"`, or whether `"dialog"` exists too
- [ ] UIKit: whether `.tabBar` trait is usable on custom containers and what VoiceOver says for it
- [ ] UIKit: whether `UIProgressView` and `UISwitch` expose any public trait a custom view can copy
- [ ] SwiftUI: whether `.isTabBar` and `.isSearchField` traits exist on iOS or only macOS
- [ ] Android Views: whether `setClassName(Spinner)` makes TalkBack say "drop-down list" for a custom trigger
- [ ] Android Views: whether `setPaneTitle()` is announced on focus or only on window change, since it is offered as the `region` and `dialog` fallback
- [ ] All: whether a native `group` (merged children) is a fair equivalent for web `role="group"`, which does not merge

## Open question

- [ ] One fidelity rating per entry (worst case across platforms, as now) or one per platform?
