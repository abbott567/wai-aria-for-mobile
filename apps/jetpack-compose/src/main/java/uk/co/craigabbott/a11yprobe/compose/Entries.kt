package uk.co.craigabbott.a11yprobe.compose

import uk.co.craigabbott.a11yprobe.compose.attributes.AriaChecked
import uk.co.craigabbott.a11yprobe.compose.attributes.AriaExpanded
import uk.co.craigabbott.a11yprobe.compose.attributes.AriaHidden
import uk.co.craigabbott.a11yprobe.compose.attributes.AriaLabel
import uk.co.craigabbott.a11yprobe.compose.attributes.AriaLabelledby

// The attributes the guide covers so far, in the order of the home list. Each has a file of its own in attributes/.
// An entry's name is the attribute's name, the same as its folder in the guide.

val entries = listOf(
    Entry("aria-label") { AriaLabel() },
    Entry("aria-labelledby") { AriaLabelledby() },
    Entry("aria-hidden") { AriaHidden() },
    Entry("aria-checked") { AriaChecked() },
    Entry("aria-expanded") { AriaExpanded() },
)
