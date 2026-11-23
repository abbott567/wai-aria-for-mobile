import SwiftUI

// The attributes the guide covers so far. One view per attribute, each with its own state, in SwiftUI only.
// An entry's name is the attribute's name, the same as its folder under attributes/ in the repo.

let entries: [Entry] = [
    Entry(1, "aria-label") { Entry01() },
    Entry(2, "aria-labelledby") { Entry02() },
    Entry(4, "aria-hidden") { Entry04() },
    Entry(6, "aria-checked") { Entry06() },
    Entry(7, "aria-expanded") { Entry07() },
]

struct Entry01: View {   // aria-label
    var body: some View {
        Variant("An icon with no text")
        Button { } label: { Image(systemName: "magnifyingglass") }.accessibilityLabel("Search")
        Variant("Visible text replaced")
        Button("X") { }.accessibilityLabel("Close")
    }
}

struct Entry02: View {   // aria-labelledby
    @State private var postcode = ""
    @State private var amount = ""
    @State private var paired = ""
    @State private var amountInside = ""
    @Namespace private var pairNS
    var body: some View {
        Variant("Named by one text element")
        LabeledContent("Postcode") { TextField("", text: $postcode).textFieldStyle(.roundedBorder) }
        Variant("Named by two text elements")
        HStack {
            Text("Amount")
            TextField("", text: $amount).textFieldStyle(.roundedBorder).accessibilityLabel("Amount in pounds")
            Text("in pounds")
        }
        // Two mistakes, shown on purpose so that they can be heard: the page says not to do either. On iOS 27 the
        // paired field was read with no name (heard by hand on 21 and 22 November 2026), and so was the field with
        // the second text beside it inside LabeledContent (heard by hand on 22 November 2026).
        Variant("Don't: pair the label with the field")
        HStack {
            Text("Postcode").accessibilityLabeledPair(role: .label, id: "pc", in: pairNS)
            TextField("", text: $paired).textFieldStyle(.roundedBorder).accessibilityLabeledPair(role: .content, id: "pc", in: pairNS)
        }
        Variant("Don't: put the second text inside LabeledContent")
        LabeledContent {
            HStack { TextField("", text: $amountInside).textFieldStyle(.roundedBorder); Text("in pounds") }
        } label: { Text("Amount") }
    }
}

struct Entry04: View {   // aria-hidden
    // Every star has a name, so it would be read if nothing hid it.
    private func star() -> some View { Image(systemName: "star.fill").accessibilityLabel("Star") }
    var body: some View {
        Variant("Hidden image")
        HStack { star().accessibilityHidden(true); Text("Featured item") }
        Variant("Hidden text")
        HStack { Text("New").accessibilityHidden(true); Text("Featured item") }
        Variant("Hidden with everything inside it")
        HStack { HStack(spacing: 4) { star(); Text("New") }.accessibilityHidden(true); Text("Featured item") }
        Variant("Set to not hidden")
        HStack { star().accessibilityHidden(false); Text("Featured item") }
        Variant("Not set")
        HStack { star(); Text("Featured item") }
        // An image with no name and nothing set, like an image with no alt text on the web.
        Variant("Not set, with no name")
        HStack { Image(systemName: "star.fill"); Text("Featured item") }
        // A mistake, shown on purpose so that it can be heard: ARIA in HTML says not to hide focusable elements.
        Variant("Don't: hide a control")
        HStack { Button("Save") { }.accessibilityHidden(true); Text("Featured item") }
    }
}

struct Entry06: View {   // aria-checked
    @State private var agreed = true
    @State private var selectAll: Bool? = nil   // nil is indeterminate
    @State private var remember = true
    private func box(_ on: Bool?) -> String { on == nil ? "minus.square" : (on! ? "checkmark.square" : "square") }
    private func value(_ on: Bool?) -> String { on == nil ? "mixed" : (on! ? "checked" : "unchecked") }
    var body: some View {
        Variant("Checked or unchecked")
        Button { agreed.toggle() } label: { Label("Agree to terms", systemImage: box(agreed)) }
            .accessibilityAddTraits(.isToggle).accessibilityValue(value(agreed))
        // Indeterminate to start with. A press checks it, and after that it checks and unchecks.
        Variant("Indeterminate")
        Button { selectAll = !(selectAll ?? false) } label: { Label("Select all", systemImage: box(selectAll)) }
            .accessibilityAddTraits(.isToggle).accessibilityValue(value(selectAll))
        Variant("Not set")
        Button("Read the terms") { }
        // A mistake, shown on purpose so that it can be heard: the checkmark is drawn, but no state is given.
        Variant("Don't: leave the state off")
        Button { remember.toggle() } label: { Label("Remember me", systemImage: box(remember)) }
    }
}

struct Entry07: View {   // aria-expanded
    @State private var delivery = false
    @State private var returns = false
    var body: some View {
        // SwiftUI has no setting for an expanded state. DisclosureGroup is its own control for showing and hiding content.
        Variant("Collapsed or expanded")
        DisclosureGroup("Delivery options", isExpanded: $delivery) {
            Text("Standard delivery takes 3 to 5 working days.")
        }
        Variant("Not set")
        Button("Contact us") { }
        // A mistake, shown on purpose so that it can be heard: the arrow turns and the text shows, but no state is given.
        Variant("Don't: leave the state off")
        Button { returns.toggle() } label: { Label("Returns policy", systemImage: returns ? "chevron.down" : "chevron.right") }
        if returns { Text("You can return an item within 30 days.") }
    }
}
