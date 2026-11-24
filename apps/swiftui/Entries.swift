import SwiftUI

// The attributes the guide covers so far, in the order of the home list. Each has a file of its own in Attributes/.
// An entry's name is the attribute's name, the same as its folder in the guide.

let entries: [Entry] = [
    Entry("aria-label") { AriaLabel() },
    Entry("aria-labelledby") { AriaLabelledby() },
    Entry("aria-hidden") { AriaHidden() },
    Entry("aria-checked") { AriaChecked() },
    Entry("aria-expanded") { AriaExpanded() },
]
