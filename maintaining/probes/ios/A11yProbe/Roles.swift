import SwiftUI
import UIKit

// Entries 22 to 44: roles. One view per entry, each with its own state.

let roleEntries: [Entry] = [
    Entry(22, "button") { Entry22() },
    Entry(23, "link") { Entry23() },
    Entry(24, "checkbox") { Entry24() },
    Entry(25, "radio") { Entry25() },
    Entry(26, "switch") { Entry26() },
    Entry(27, "textbox") { Entry27() },
    Entry(28, "combobox") { Entry28() },
    Entry(29, "slider") { Entry29() },
    Entry(30, "spinbutton") { Entry30() },
    Entry(31, "progressbar") { Entry31() },
    Entry(32, "heading") { Entry32() },
    Entry(33, "img") { Entry33() },
    Entry(34, "list") { Entry34() },
    Entry(35, "table") { Entry35() },
    Entry(36, "tablist") { Entry36() },
    Entry(37, "menu") { Entry37() },
    Entry(38, "dialog") { Entry38() },
    Entry(39, "alert") { Entry39() },
    Entry(40, "tooltip") { Entry40() },
    Entry(41, "group") { Entry41() },
    Entry(42, "landmarks") { Entry42() },
    Entry(43, "separator") { Entry43() },
    Entry(44, "presentation") { Entry44() },
]

struct Entry22: View {   // button
    var body: some View {
        Framework("SwiftUI") { Button("Save") { } }
        Framework("UIKit") { UIKitView { uiButton("Save") } }
    }
}

struct Entry23: View {   // link
    var body: some View {
        Framework("SwiftUI") {
            Link("Delivery policy", destination: URL(string: "https://example.com")!)
            Text("Read the [delivery policy](https://example.com).")
        }
        Framework("UIKit") {
            UIKitView { let b = uiButton("Delivery policy"); b.accessibilityTraits = .link; return b }
        }
    }
}

struct Entry24: View {   // checkbox
    @State private var updates = true
    var body: some View {
        Framework("SwiftUI") {
            Variant("Use Toggle")
            Toggle("Send me updates", isOn: $updates)
            Variant("Custom control")
            Button { updates.toggle() } label: { Label("Send me updates", systemImage: updates ? "checkmark.square" : "square") }
                .accessibilityAddTraits(.isToggle).accessibilityValue(updates ? "checked" : "unchecked")
        }
        Framework("UIKit") {
            UIKitView { let b = uiButton("Send me updates") { b in b.accessibilityValue = b.accessibilityValue == "checked" ? "unchecked" : "checked" }; b.accessibilityTraits = [.toggleButton]; b.accessibilityValue = "checked"; return b }
        }
    }
}

struct Entry25: View {   // radio / radiogroup
    @State private var speed = "Standard"
    var body: some View {
        Framework("SwiftUI") {
            HStack {
                ForEach(["Standard", "Express"], id: \.self) { s in
                    Button(s) { speed = s }.accessibilityAddTraits(speed == s ? .isSelected : [])
                }
            }.accessibilityElement(children: .contain).accessibilityLabel("Delivery speed")
        }
        Framework("UIKit") {
            UIKitView { SemanticGroupView(label: "Delivery speed", titles: ["Standard", "Express"], selectedFirst: true) }
        }
    }
}

struct Entry26: View {   // switch
    @State private var notify = true
    var body: some View {
        Framework("SwiftUI") { Toggle("Notifications", isOn: $notify) }
        Framework("UIKit") {
            UIKitView { let s = UISwitch(); s.isOn = true; s.accessibilityLabel = "Notifications"; return s }
        }
    }
}

struct Entry27: View {   // textbox / searchbox
    @State private var town = ""
    @State private var query = ""
    var body: some View {
        Framework("SwiftUI") {
            Variant("Use TextField")
            TextField("Town", text: $town).textFieldStyle(.roundedBorder)
            Variant("Search field")
            TextField("Search", text: $query).textFieldStyle(.roundedBorder).accessibilityAddTraits(.isSearchField)
        }
        Framework("UIKit") {
            Variant("Use UITextField")
            UIKitView { let t = UITextField(); t.borderStyle = .roundedRect; t.accessibilityLabel = "Town"; return t }
            Variant("Search field")
            UIKitView { let s = UISearchBar(); s.placeholder = "Search"; return s }
        }
    }
}

struct Entry28: View {   // combobox / listbox / option
    @State private var country = "United Kingdom"
    var body: some View {
        Framework("SwiftUI") {
            Picker("Country", selection: $country) { ForEach(["United Kingdom", "Ireland", "France"], id: \.self) { Text($0) } }.pickerStyle(.menu)
        }
        Framework("UIKit") {
            UIKitView { let b = uiButton("Country: United Kingdom"); b.menu = UIMenu(children: ["United Kingdom", "Ireland", "France"].map { UIAction(title: $0, state: $0 == "United Kingdom" ? .on : .off) { _ in } }); b.showsMenuAsPrimaryAction = true; return b }
        }
    }
}

struct Entry29: View {   // slider
    @State private var brightness = 60.0
    var body: some View {
        Framework("SwiftUI") { Slider(value: $brightness, in: 0...100) { Text("Brightness") } }
        Framework("UIKit") {
            UIKitView { let s = UISlider(); s.value = 0.6; s.accessibilityLabel = "Brightness"; return s }
        }
    }
}

struct Entry30: View {   // spinbutton
    @State private var quantity = 2
    var body: some View {
        Framework("SwiftUI") {
            Variant("Stepper")
            Stepper("Quantity: \(quantity)", value: $quantity, in: 1...10)
            Variant("One adjustable element")
            Text("Quantity: \(quantity)").accessibilityElement().accessibilityLabel("Quantity").accessibilityValue("\(quantity)")
                .accessibilityAdjustableAction { d in if d == .increment { quantity = min(10, quantity + 1) } else { quantity = max(1, quantity - 1) } }
        }
        Framework("UIKit") {
            UIKitView { let s = UIStepper(); s.value = 2; s.minimumValue = 1; s.maximumValue = 10; s.accessibilityLabel = "Quantity"; return s }
        }
    }
}

struct Entry31: View {   // progressbar
    var body: some View {
        Framework("SwiftUI") {
            ProgressView("Upload progress", value: 0.7)
            ProgressView("Working")
        }
        Framework("UIKit") {
            UIKitView { let p = UIProgressView(progressViewStyle: .default); p.progress = 0.7; p.accessibilityLabel = "Upload progress"; return p }
        }
    }
}

struct Entry32: View {   // heading
    var body: some View {
        Framework("SwiftUI") { Text("Your basket").font(.headline).accessibilityAddTraits(.isHeader) }
        Framework("UIKit") {
            UIKitView { let l = UILabel(); l.text = "Your basket"; l.font = .preferredFont(forTextStyle: .headline); l.accessibilityTraits = .header; return l }
        }
    }
}

struct Entry33: View {   // img
    var body: some View {
        Framework("SwiftUI") {
            Image(systemName: "bicycle").accessibilityLabel("A red bicycle leaning on a wall")
            HStack { Image(systemName: "circle.fill").accessibilityHidden(true); Text("Decorative dot before this text") }
        }
        Framework("UIKit") {
            UIKitView { let v = UIImageView(image: UIImage(systemName: "bicycle")); v.isAccessibilityElement = true; v.accessibilityLabel = "A red bicycle leaning on a wall"; return v }
        }
    }
}

struct Entry34: View {   // list / listitem
    var body: some View {
        Framework("SwiftUI") {
            Text("3 items").font(.headline).accessibilityAddTraits(.isHeader)
            Text("Apples"); Text("Pears"); Text("Plums")
        }
        Framework("UIKit") { NoComponent("UIKit") }
    }
}

struct Entry35: View {   // table / grid / row / cell
    var body: some View {
        Framework("SwiftUI") {
            Grid {
                GridRow { Text("Item").bold(); Text("Price").bold() }
                GridRow { Text("Apples"); Text("£1.20").accessibilityLabel("Price, £1.20") }
                GridRow { Text("Pears"); Text("£1.50").accessibilityLabel("Price, £1.50") }
            }.accessibilityElement(children: .contain).accessibilityLabel("Prices")
        }
        Framework("UIKit") { NoComponent("UIKit") }
    }
}

struct Entry36: View {   // tablist / tab / tabpanel
    @State private var tab = 0
    var body: some View {
        Framework("SwiftUI") {
            HStack {
                ForEach(0..<2) { i in
                    Button(["Summary", "Items"][i]) { tab = i }.accessibilityAddTraits(tab == i ? .isSelected : [])
                }
            }.accessibilityElement(children: .contain).accessibilityAddTraits(.isTabBar).accessibilityLabel("Order")
            Text(tab == 0 ? "Two items, £2.70" : "Apples, Pears")
        }
        Framework("UIKit") {
            UIKitView { TabBarView(label: "Order", titles: ["Summary", "Items"]) }
        }
    }
}

struct Entry37: View {   // menu / menuitem
    var body: some View {
        Framework("SwiftUI") {
            Menu("Edit") { Button("Cut") { }; Button("Copy") { }; Button("Paste") { } }
        }
        Framework("UIKit") {
            UIKitView { let b = uiButton("Edit"); b.menu = UIMenu(children: ["Cut", "Copy", "Paste"].map { UIAction(title: $0) { _ in } }); b.showsMenuAsPrimaryAction = true; return b }
        }
    }
}

struct Entry38: View {   // dialog / alertdialog
    @State private var showDialog = false
    @State private var showAlert = false
    var body: some View {
        Framework("SwiftUI") {
            Button("Open dialog") { showDialog = true }
                .sheet(isPresented: $showDialog) { VStack { Text("Edit name").font(.headline).accessibilityAddTraits(.isHeader); Button("Done") { showDialog = false } }.padding() }
            Button("Open alert dialog") { showAlert = true }
                .alert("Discard changes?", isPresented: $showAlert) { Button("Keep", role: .cancel) { }; Button("Discard", role: .destructive) { } }
        }
        Framework("UIKit") {
            UIKitView { uiButton("Open alert dialog") { b in presentAlert(from: b, title: "Discard changes?", cancel: "Keep", confirm: "Discard") } }
        }
    }
}

struct Entry39: View {   // alert / status
    @State private var status = ""
    @StateObject private var uikit = AlertMessage()
    var body: some View {
        Framework("SwiftUI") {
            Button("Save draft") { status = "Saved"; announce("Saved", priority: .low) }
            Button("Break connection") { announce("Connection lost", priority: .high) }
            Text(status)
        }
        Framework("UIKit") {
            UIKitView { uikit.button }
            if uikit.shown { UIKitView { uikit.label } }
        }
    }
}

struct Entry40: View {   // tooltip
    @State private var showTip = false
    @StateObject private var uikit = Tooltip()
    var body: some View {
        Framework("SwiftUI") {
            Button("Info") { showTip.toggle() }.accessibilityHint("Prices include VAT")
            if showTip { Text("Prices include VAT") }
        }
        Framework("UIKit") {
            UIKitView { uikit.button }
            if uikit.shown { UIKitView { uikit.label } }
        }
    }
}

struct Entry41: View {   // group / region
    var body: some View {
        Framework("SwiftUI") {
            Variant("Named group that keeps its children")
            HStack { Button("Standard") { }; Button("Express") { } }.accessibilityElement(children: .contain).accessibilityLabel("Delivery options")
            Variant("Merge into one element")
            HStack { Text("Two items,"); Text("£2.70") }.accessibilityElement(children: .combine)
        }
        Framework("UIKit") {
            UIKitView { SemanticGroupView(label: "Delivery options", titles: ["Standard", "Express"]) }
        }
    }
}

struct Entry42: View {   // banner / navigation / main / contentinfo
    var body: some View {
        Framework("SwiftUI") {
            Text("Landmarks have no equivalent; use headings.").accessibilityAddTraits(.isHeader)
        }
        Framework("UIKit") { NoComponent("UIKit") }
    }
}

struct Entry43: View {   // separator
    var body: some View {
        Framework("SwiftUI") {
            Text("Before the rule"); Divider(); Text("After the rule")
        }
        Framework("UIKit") { NoComponent("UIKit") }
    }
}

struct Entry44: View {   // presentation / none
    var body: some View {
        Framework("SwiftUI") {
            Image(systemName: "square.dashed").accessibilityHidden(true)
            Text("Text after a presentational image")
        }
        Framework("UIKit") { NoComponent("UIKit") }
    }
}
