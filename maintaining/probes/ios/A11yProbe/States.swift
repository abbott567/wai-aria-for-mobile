import SwiftUI
import UIKit

// Entries 1 to 21: states and properties. One view per entry, each with its own state.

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
        Framework("SwiftUI") {
            Button { } label: { Image(systemName: "magnifyingglass") }.accessibilityLabel("Search")
        }
        Framework("UIKit") {
            UIKitView { let b = UIButton(type: .system); b.setImage(UIImage(systemName: "magnifyingglass"), for: .normal); b.accessibilityLabel = "Search"; return b }
        }
    }
}

struct Entry02: View {   // aria-labelledby
    @State private var postcode = ""
    @Namespace private var pairNS
    var body: some View {
        Framework("SwiftUI") {
            Variant("Pair the label with the field")
            HStack {
                Text("Postcode").accessibilityLabeledPair(role: .label, id: "pc", in: pairNS)
                TextField("", text: $postcode).textFieldStyle(.roundedBorder).accessibilityLabeledPair(role: .content, id: "pc", in: pairNS)
            }
            Variant("Use LabeledContent")
            LabeledContent("Postcode") { TextField("", text: $postcode).textFieldStyle(.roundedBorder) }
        }
        Framework("UIKit") {
            UIKitView { let t = UITextField(); t.borderStyle = .roundedRect; t.accessibilityLabel = "Postcode"; return t }
        }
    }
}

struct Entry03: View {   // aria-describedby
    var body: some View {
        Framework("SwiftUI") {
            Variant("Hint for action help")
            Button("Open report") { }.accessibilityHint("Opens in a new window")
            Variant("Custom content for text that must be heard")
            Button("Open report") { }.accessibilityCustomContent("Note", "Opens in a new window", importance: .high)
        }
        Framework("UIKit") {
            Variant("Hint for action help")
            UIKitView { let b = uiButton("Open report"); b.accessibilityHint = "Opens in a new window"; return b }
            Variant("Custom content for text that must be heard")
            UIKitView { let b = CustomContentButton(type: .system); b.setTitle("Open report", for: .normal); return b }
        }
    }
}

struct Entry04: View {   // aria-hidden
    var body: some View {
        Framework("SwiftUI") {
            HStack { Image(systemName: "star.fill").accessibilityHidden(true); Text("Featured item") }
        }
        Framework("UIKit") {
            UIKitView { let v = UIImageView(image: UIImage(systemName: "star.fill")); v.isAccessibilityElement = false; return v }
        }
    }
}

struct Entry05: View {   // aria-expanded
    @State private var expanded = false
    var body: some View {
        Framework("SwiftUI") {
            Button("Show details") { expanded.toggle() }.accessibilityValue(expanded ? "Expanded" : "Collapsed")
            if expanded { Text("Delivery takes 3 to 5 days.") }
        }
        Framework("UIKit") {
            UIKitView { let b = uiButton("Show details") { b in b.accessibilityValue = b.accessibilityValue == "Expanded" ? "Collapsed" : "Expanded" }; b.accessibilityValue = "Collapsed"; return b }
        }
    }
}

struct Entry06: View {   // aria-checked
    @State private var agreed = true
    var body: some View {
        Framework("SwiftUI") {
            Button { agreed.toggle() } label: { Label("Agree to terms", systemImage: agreed ? "checkmark.square" : "square") }
                .accessibilityAddTraits(.isToggle).accessibilityValue(agreed ? "checked" : "unchecked")
            Button { } label: { Label("Select all", systemImage: "minus.square") }.accessibilityAddTraits(.isToggle).accessibilityValue("mixed")
        }
        Framework("UIKit") {
            Variant("Toggle button trait with a value")
            UIKitView { let b = uiButton("Agree to terms") { b in b.accessibilityValue = b.accessibilityValue == "checked" ? "unchecked" : "checked" }; b.accessibilityTraits = [.toggleButton]; b.accessibilityValue = "checked"; return b }
            Variant("Before iOS 17")
            UIKitView { let b = uiButton("Agree to terms") { b in b.accessibilityValue = b.accessibilityValue == "checked" ? "unchecked" : "checked" }; b.accessibilityTraits = [.button]; b.accessibilityValue = "checked"; return b }
        }
    }
}

struct Entry07: View {   // aria-selected
    @State private var inbox = 0
    var body: some View {
        Framework("SwiftUI") {
            HStack {
                ForEach(0..<2) { i in
                    Button(["Inbox", "Sent"][i]) { inbox = i }.accessibilityAddTraits(inbox == i ? .isSelected : [])
                }
            }
        }
        Framework("UIKit") {
            UIKitView { SemanticGroupView(label: "Folders", titles: ["Inbox", "Sent"], selectedFirst: true) }
        }
    }
}

struct Entry08: View {   // aria-pressed
    @State private var pressed = true
    var body: some View {
        Framework("SwiftUI") {
            Button("Bold") { pressed.toggle() }.accessibilityAddTraits(.isToggle).accessibilityValue(pressed ? "On" : "Off")
        }
        Framework("UIKit") {
            UIKitView { let b = uiButton("Bold") { b in b.accessibilityValue = b.accessibilityValue == "On" ? "Off" : "On" }; b.accessibilityTraits = [.toggleButton]; b.accessibilityValue = "On"; return b }
        }
    }
}

struct Entry09: View {   // aria-disabled
    var body: some View {
        Framework("SwiftUI") {
            Button("Submit") { }.disabled(true)
        }
        Framework("UIKit") {
            Variant("Disable the control")
            UIKitView { let b = uiButton("Submit"); b.isEnabled = false; return b }
            Variant("Custom element")
            UIKitView { NotEnabledLabel(text: "Submit") }
        }
    }
}

struct Entry10: View {   // aria-current
    var body: some View {
        Framework("SwiftUI") {
            HStack { Text("Home").accessibilityAddTraits([.isLink, .isSelected]); Text("Orders").accessibilityAddTraits(.isLink); Text("Account").accessibilityAddTraits(.isLink) }
        }
        Framework("UIKit") {
            UIKitView { let b = uiButton("Home"); b.accessibilityTraits = [.link, .selected]; return b }
        }
    }
}

struct Entry11: View {   // aria-busy
    @State private var loading = "Not started"
    var body: some View {
        Framework("SwiftUI") {
            Button("Load results") {
                loading = "Loading results"
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) { loading = "3 results loaded"; announce("Results loaded") }
            }
            Text(loading)
        }
        Framework("UIKit") { NoComponent("UIKit") }
    }
}

struct Entry12: View {   // aria-invalid + aria-errormessage
    @State private var email = "craig@"
    @State private var emailInvalid = false
    var body: some View {
        Framework("SwiftUI") {
            TextField("Email", text: $email).textFieldStyle(.roundedBorder)
                .accessibilityValue(emailInvalid ? "\(email), invalid, enter an email address in the correct format" : email)
            if emailInvalid { Text("Enter an email address in the correct format").foregroundStyle(.red).font(.footnote) }
            Button("Validate") {
                emailInvalid = !email.contains("@") || email.hasSuffix("@")
                if emailInvalid { announce("Enter an email address in the correct format") }
            }
        }
        Framework("UIKit") {
            UIKitView { InvalidTextField(label: "Email") }
        }
    }
}

struct Entry13: View {   // aria-live
    @State private var basket = 0
    @StateObject private var uikit = LiveRegion()
    var body: some View {
        Framework("SwiftUI") {
            Button("Add item") { basket += 1; announce("\(basket) items in basket", priority: .low) }
            Text("\(basket) items in basket")
        }
        Framework("UIKit") {
            UIKitView { uikit.button }
            UIKitView { uikit.label }
        }
    }
}

struct Entry14: View {   // aria-modal
    @State private var showModal = false
    var body: some View {
        Framework("SwiftUI") {
            Button("Delete item") { showModal = true }
                .sheet(isPresented: $showModal) {
                    VStack(spacing: 16) {
                        Text("Delete this item?").font(.headline).accessibilityAddTraits(.isHeader)
                        Text("This cannot be undone.")
                        HStack { Button("Cancel") { showModal = false }; Button("Delete") { showModal = false } }
                    }.padding().accessibilityAddTraits(.isModal)
                }
        }
        Framework("UIKit") {
            UIKitView { uiButton("Delete item") { b in presentAlert(from: b, title: "Delete this item?") } }
        }
    }
}

struct Entry15: View {   // aria-valuenow / valuemin / valuemax / valuetext
    @State private var volume = 40
    var body: some View {
        Framework("SwiftUI") {
            Rectangle().fill(.gray.opacity(0.3)).frame(height: 8)
                .overlay(alignment: .leading) { Rectangle().fill(.blue).frame(width: CGFloat(volume) * 2, height: 8) }
                .accessibilityElement().accessibilityLabel("Volume").accessibilityValue("\(volume) percent")
                .accessibilityAdjustableAction { d in if d == .increment { volume = min(100, volume + 10) } else { volume = max(0, volume - 10) } }
        }
        Framework("UIKit") {
            UIKitView { AdjustableView() }
        }
    }
}

struct Entry16: View {   // aria-haspopup
    var body: some View {
        Framework("SwiftUI") {
            Variant("Use Menu")
            Menu("Options") { Button("Rename") { }; Button("Delete") { } }
            Variant("Say it in the hint")
            Button("Options") { }.accessibilityHint("Opens a menu")
        }
        Framework("UIKit") {
            Variant("Use a system menu")
            UIKitView { let b = uiButton("Options"); b.menu = UIMenu(children: [UIAction(title: "Rename") { _ in }, UIAction(title: "Delete") { _ in }]); b.showsMenuAsPrimaryAction = true; return b }
            Variant("Say it in the hint")
            UIKitView { let b = uiButton("Options") { b in presentSheet(from: b, actions: ["Rename", "Delete"]) }; b.accessibilityHint = "Opens a menu"; return b }
        }
    }
}

struct Entry17: View {   // aria-level
    var body: some View {
        Framework("SwiftUI") {
            Text("Delivery").font(.title3).accessibilityAddTraits(.isHeader).accessibilityHeading(.h2)
        }
        Framework("UIKit") {
            UIKitView { let l = UILabel(); l.text = "Returns"; l.font = .preferredFont(forTextStyle: .title3); l.accessibilityTraits = .header; return l }
        }
    }
}

struct Entry18: View {   // aria-posinset / aria-setsize
    var body: some View {
        Framework("SwiftUI") {
            ForEach(Array(["Apples", "Pears", "Plums"].enumerated()), id: \.offset) { i, t in Text(t).accessibilityLabel("\(t), \(i + 1) of 3") }
        }
        Framework("UIKit") { NoComponent("UIKit") }
    }
}

struct Entry19: View {   // aria-required
    @State private var name = ""
    var body: some View {
        Framework("SwiftUI") {
            TextField("Name (required)", text: $name).textFieldStyle(.roundedBorder)
        }
        Framework("UIKit") { NoComponent("UIKit") }
    }
}

struct Entry20: View {   // aria-roledescription
    var body: some View {
        Framework("SwiftUI") {
            Text("Welcome to the tour").accessibilityLabel("Welcome to the tour, slide")
        }
        Framework("UIKit") { NoComponent("UIKit") }
    }
}

struct Entry21: View {   // aria-controls / aria-owns / aria-flowto
    @State private var showFilters = false
    @AccessibilityFocusState private var filtersFocused: Bool
    var body: some View {
        Framework("SwiftUI") {
            Button("Toggle filters") { showFilters.toggle(); if showFilters { DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { filtersFocused = true } } }.accessibilitySortPriority(2)
            if showFilters { Text("Filter panel content").accessibilitySortPriority(1).accessibilityFocused($filtersFocused) }
        }
        Framework("UIKit") { NoComponent("UIKit") }
    }
}
