package uk.co.craigabbott.a11yprobe.views

import uk.co.craigabbott.a11yprobe.views.attributes.ariaChecked
import uk.co.craigabbott.a11yprobe.views.attributes.ariaExpanded
import uk.co.craigabbott.a11yprobe.views.attributes.ariaHidden
import uk.co.craigabbott.a11yprobe.views.attributes.ariaLabel
import uk.co.craigabbott.a11yprobe.views.attributes.ariaLabelledby

// The attributes the guide covers so far, in the order of the home list. Each has a file of its own in attributes/.
// An entry's name is the attribute's name, the same as its folder in the guide.

val entries = listOf(
    Entry("aria-label", ::ariaLabel),
    Entry("aria-labelledby", ::ariaLabelledby),
    Entry("aria-hidden", ::ariaHidden),
    Entry("aria-checked", ::ariaChecked),
    Entry("aria-expanded", ::ariaExpanded),
)
