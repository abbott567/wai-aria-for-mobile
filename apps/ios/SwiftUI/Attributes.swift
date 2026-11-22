import SwiftUI

// The attributes the guide covers so far. One view per attribute, each with its own state, in SwiftUI only.
// An entry's name is the attribute's name, the same as its folder under attributes/ in the repo.

let entries: [Entry] = [
    Entry(1, "aria-label") { Entry01() },
    Entry(2, "aria-labelledby") { Entry02() },
    Entry(4, "aria-hidden") { Entry04() },
    Entry(6, "aria-checked") { Entry06() },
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
    @Namespace private var pairNS
    var body: some View {
        Variant("Named by one text element")
        LabeledContent("Postcode") { TextField("", text: $postcode).textFieldStyle(.roundedBorder) }
        Variant("Named by two text elements")
        LabeledContent {
            HStack { TextField("", text: $amount).textFieldStyle(.roundedBorder); Text("in pounds") }
        } label: { Text("Amount") }
        // A mistake, shown on purpose so that it can be heard: the page says not to do this. On iOS 27 the paired
        // field was read with no name (heard by hand on 21 November 2026).
        Variant("Don't: pair the label with the field")
        HStack {
            Text("Postcode").accessibilityLabeledPair(role: .label, id: "pc", in: pairNS)
            TextField("", text: $paired).textFieldStyle(.roundedBorder).accessibilityLabeledPair(role: .content, id: "pc", in: pairNS)
        }
    }
}

struct Entry04: View {   // aria-hidden
    var body: some View {
        HStack { Image(systemName: "star.fill").accessibilityHidden(true); Text("Featured item") }
    }
}

struct Entry06: View {   // aria-checked
    @State private var agreed = true
    var body: some View {
        Button { agreed.toggle() } label: { Label("Agree to terms", systemImage: agreed ? "checkmark.square" : "square") }
            .accessibilityAddTraits(.isToggle).accessibilityValue(agreed ? "checked" : "unchecked")
        Button { } label: { Label("Select all", systemImage: "minus.square") }.accessibilityAddTraits(.isToggle).accessibilityValue("mixed")
    }
}
