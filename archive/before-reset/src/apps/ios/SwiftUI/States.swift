import SwiftUI

// Entries 1 to 21: states and properties. One view per entry, each with its own state, in SwiftUI only.

let stateEntries: [Entry] = [
    Entry(1, "aria-label") { Entry01() },
    Entry(2, "aria-labelledby") { Entry02() },
    Entry(3, "aria-describedby") { Entry03() },
    Entry(4, "aria-hidden") { Entry04() },
    Entry(5, "aria-expanded") { Entry05() },
    Entry(6, "aria-checked") { Entry06() },
    Entry(7, "aria-selected") { Entry07() },
    Entry(8, "aria-pressed") { Entry08() },
    Entry(9, "aria-disabled") { Entry09() },
    Entry(10, "aria-current") { Entry10() },
    Entry(11, "aria-busy") { Entry11() },
    Entry(12, "aria-invalid") { Entry12() },
    Entry(13, "aria-live") { Entry13() },
    Entry(14, "aria-modal") { Entry14() },
    Entry(15, "aria-valuenow") { Entry15() },
    Entry(16, "aria-haspopup") { Entry16() },
    Entry(17, "aria-level") { Entry17() },
    Entry(18, "aria-posinset") { Entry18() },
    Entry(19, "aria-required") { Entry19() },
    Entry(20, "aria-roledescription") { Entry20() },
    Entry(21, "aria-controls") { Entry21() },
]

struct Entry01: View {   // aria-label
    var body: some View {
        Button { } label: { Image(systemName: "magnifyingglass") }.accessibilityLabel("Search")
    }
}

struct Entry02: View {   // aria-labelledby
    @State private var postcode = ""
    @Namespace private var pairNS
    var body: some View {
        Variant("Pair the label with the field")
        HStack {
            Text("Postcode").accessibilityLabeledPair(role: .label, id: "pc", in: pairNS)
            TextField("", text: $postcode).textFieldStyle(.roundedBorder).accessibilityLabeledPair(role: .content, id: "pc", in: pairNS)
        }
        Variant("Use LabeledContent")
        LabeledContent("Postcode") { TextField("", text: $postcode).textFieldStyle(.roundedBorder) }
    }
}

struct Entry03: View {   // aria-describedby
    var body: some View {
        Variant("Hint for action help")
        Button("Open report") { }.accessibilityHint("Opens in a new window")
        Variant("Custom content for text that must be heard")
        Button("Open report") { }.accessibilityCustomContent("Note", "Opens in a new window", importance: .high)
    }
}

struct Entry04: View {   // aria-hidden
    var body: some View {
        HStack { Image(systemName: "star.fill").accessibilityHidden(true); Text("Featured item") }
    }
}

struct Entry05: View {   // aria-expanded
    @State private var expanded = false
    var body: some View {
        Button("Show details") { expanded.toggle() }.accessibilityValue(expanded ? "Expanded" : "Collapsed")
        if expanded { Text("Delivery takes 3 to 5 days.") }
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

struct Entry07: View {   // aria-selected
    @State private var inbox = 0
    var body: some View {
        HStack {
            ForEach(0..<2) { i in
                Button(["Inbox", "Sent"][i]) { inbox = i }.accessibilityAddTraits(inbox == i ? .isSelected : [])
            }
        }
    }
}

struct Entry08: View {   // aria-pressed
    @State private var pressed = true
    var body: some View {
        Button("Bold") { pressed.toggle() }.accessibilityAddTraits(.isToggle).accessibilityValue(pressed ? "On" : "Off")
    }
}

struct Entry09: View {   // aria-disabled
    var body: some View {
        Button("Submit") { }.disabled(true)
    }
}

struct Entry10: View {   // aria-current
    var body: some View {
        HStack { Text("Home").accessibilityAddTraits([.isLink, .isSelected]); Text("Orders").accessibilityAddTraits(.isLink); Text("Account").accessibilityAddTraits(.isLink) }
    }
}

struct Entry11: View {   // aria-busy
    @State private var loading = "Not started"
    var body: some View {
        Button("Load results") {
            loading = "Loading results"
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) { loading = "3 results loaded"; announce("Results loaded") }
        }
        Text(loading)
    }
}

struct Entry12: View {   // aria-invalid + aria-errormessage
    @State private var email = "craig@"
    @State private var emailInvalid = false
    var body: some View {
        TextField("Email", text: $email).textFieldStyle(.roundedBorder)
            .accessibilityValue(emailInvalid ? "\(email), invalid, enter an email address in the correct format" : email)
        if emailInvalid { Text("Enter an email address in the correct format").foregroundStyle(.red).font(.footnote) }
        Button("Validate") {
            emailInvalid = !email.contains("@") || email.hasSuffix("@")
            if emailInvalid { announce("Enter an email address in the correct format") }
        }
    }
}

struct Entry13: View {   // aria-live
    @State private var basket = 0
    var body: some View {
        Button("Add item") { basket += 1; announce("\(basket) items in basket", priority: .low) }
        Text("\(basket) items in basket")
    }
}

struct Entry14: View {   // aria-modal
    @State private var showModal = false
    var body: some View {
        Button("Delete item") { showModal = true }
            .sheet(isPresented: $showModal) {
                VStack(spacing: 16) {
                    Text("Delete this item?").font(.headline).accessibilityAddTraits(.isHeader)
                    Text("This cannot be undone.")
                    HStack { Button("Cancel") { showModal = false }; Button("Delete") { showModal = false } }
                }.padding().accessibilityAddTraits(.isModal)
            }
    }
}

struct Entry15: View {   // aria-valuenow / valuemin / valuemax / valuetext
    @State private var volume = 40
    var body: some View {
        Rectangle().fill(.gray.opacity(0.3)).frame(height: 8)
            .overlay(alignment: .leading) { Rectangle().fill(.blue).frame(width: CGFloat(volume) * 2, height: 8) }
            .accessibilityElement().accessibilityLabel("Volume").accessibilityValue("\(volume) percent")
            .accessibilityAdjustableAction { d in if d == .increment { volume = min(100, volume + 10) } else { volume = max(0, volume - 10) } }
    }
}

struct Entry16: View {   // aria-haspopup
    var body: some View {
        Variant("Use Menu")
        Menu("Options") { Button("Rename") { }; Button("Delete") { } }
        Variant("Say it in the hint")
        Button("Options") { }.accessibilityHint("Opens a menu")
    }
}

struct Entry17: View {   // aria-level
    var body: some View {
        Text("Delivery").font(.title3).accessibilityAddTraits(.isHeader).accessibilityHeading(.h2)
    }
}

struct Entry18: View {   // aria-posinset / aria-setsize
    var body: some View {
        ForEach(Array(["Apples", "Pears", "Plums"].enumerated()), id: \.offset) { i, t in Text(t).accessibilityLabel("\(t), \(i + 1) of 3") }
    }
}

struct Entry19: View {   // aria-required
    @State private var name = ""
    var body: some View {
        TextField("Name (required)", text: $name).textFieldStyle(.roundedBorder)
    }
}

struct Entry20: View {   // aria-roledescription
    var body: some View {
        Text("Welcome to the tour").accessibilityLabel("Welcome to the tour, slide")
    }
}

struct Entry21: View {   // aria-controls / aria-owns / aria-flowto
    @State private var showFilters = false
    @AccessibilityFocusState private var filtersFocused: Bool
    var body: some View {
        Button("Toggle filters") { showFilters.toggle(); if showFilters { DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { filtersFocused = true } } }.accessibilitySortPriority(2)
        if showFilters { Text("Filter panel content").accessibilitySortPriority(1).accessibilityFocused($filtersFocused) }
    }
}
