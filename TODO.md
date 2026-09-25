# TODO

## Next steps

- [x] Roles table: fill `roles.md` (`role` values to UIKit traits, SwiftUI traits, Android roles and `Role` in Compose, RN `accessibilityRole`) - done 23 Sep 2026, drafted from memory
- [x] Fill the SwiftUI and Compose lines - done 23 Sep 2026 from Appt's own SwiftUI and Compose samples (the `appt-samples` repo, which the code-examples repo lacks). The annotation kit notes were not found on disk
- [x] Locate the annotation kit notes and check them against the SwiftUI and Compose lines - found 25 Sep 2026, now in `annotation-kit/`, merged; superseded parts listed in `annotation-kit/README.md`
- [ ] Work through the verify list below
- [ ] Decide whether Flutter gets a line
- [ ] Decide whether the entries become a data file (JSON or YAML) for a build, once the content settles. Converted from tables to sections on 23 Sep 2026 for readability; YAML is the next step if a build is wanted

## Verify

Entries drafted from memory. Check against current platform docs before trusting.

- [ ] React Native: how `accessibilityState.expanded` and `busy` are surfaced on iOS, given UIKit has no trait for either
- [ ] React Native: whether an error-message prop exists on `TextInput`, and on which platforms
- [x] Jetpack Compose: `invisibleToUser()` is replaced by `hideFromAccessibility()`; Appt's current sample uses the new name
- [x] Jetpack Compose: no labelled-by relationship exists; Appt's input-label sample says so and links an open Google issue. Described-by still unchecked
- [ ] Jetpack Compose: which `Role` a toggle button should use with `Modifier.toggleable()`
- [ ] SwiftUI: whether there is an accessibility-only disabled trait, separate from `.disabled()`
- [x] SwiftUI: the `.isModal` trait exists; Appt's modal sample uses it
- [ ] SwiftUI: whether `.accessibilityLabeledPair()` is a fair equivalent for `aria-labelledby` or only groups a label with its content
- [ ] Android Views: minimum API levels for `setRoleDescription()`, `setError()` and `setContentInvalid()`
- [ ] iOS: `.toggleButton` (UIKit) and `.isToggle` (SwiftUI) both arrived in iOS 17; confirm
- [ ] Appt: its React Native state example passes a string where the prop takes an object, so Appt lines need checking rather than copying

Roles (`roles.md`):

- [ ] Jetpack Compose: Appt lists eight `Role` values including `DropdownList` and `ValuePicker`; check whether `Carousel` exists and which release added each
- [ ] Jetpack Compose: whether `DropdownMenu` / `DropdownMenuItem` set any role, and whether `Tab` sets `Role.Tab`
- [ ] React Native: full value lists for `role` and `accessibilityRole`; which of `listitem`, `tabpanel`, `separator`, `row`, `cell`, `group` each accepts
- [ ] React Native: what `role="grid"`, `"row"`, `"cell"` and the landmark roles do on iOS (believed nothing)
- [ ] React Native: whether `accessibilityRole="alert"` is the right pair for `role="dialog"`, or whether `"dialog"` exists too
- [ ] UIKit: whether `.tabBar` trait is usable on custom containers and what VoiceOver says for it
- [ ] UIKit: whether `UIProgressView` and `UISwitch` expose any public trait a custom view can copy
- [ ] SwiftUI: whether `.isTabBar` and `.isSearchField` traits exist on iOS or only macOS (the annotation kit lists both without a platform note)
- [ ] Android Views: whether `setClassName(Spinner)` makes TalkBack say "drop-down list" for a custom trigger
- [ ] Android Views: whether `setPaneTitle()` is announced on focus or only on window change, since it is offered as the `region` and `dialog` fallback
- [ ] All: whether a native `group` (merged children) is a fair equivalent for web `role="group"`, which does not merge

From the annotation kit (`annotation-kit/later-findings.md`):

- [ ] Android Views: whether `setCanOpenPopup(true)` produces any TalkBack announcement
- [ ] Jetpack Compose: whether a `roleDescription` semantic exists (flagged uncertain in Sept 2026)
- [ ] iOS: exact version that introduced `AXCustomContent` / `.accessibilityCustomContent()`
- [ ] SwiftUI: whether `.accessibilityElement(children: .combine)` breaks text-field editing, as the kit warns

## Open question

- [ ] One fidelity rating per entry (worst case across platforms, as now) or one per platform?
