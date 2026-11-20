import SwiftUI

// Entries 22 to 44: roles. One view per entry, each with its own state, in SwiftUI only.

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
        Button("Save") { }
    }
}

struct Entry23: View {   // link
    var body: some View {
        Link("Delivery policy", destination: URL(string: "https://example.com")!)
        Text("Read the [delivery policy](https://example.com).")
    }
}

struct Entry24: View {   // checkbox
    @State private var updates = true
    var body: some View {
        Variant("Use Toggle")
        Toggle("Send me updates", isOn: $updates)
        Variant("Custom control")
        Button { updates.toggle() } label: { Label("Send me updates", systemImage: updates ? "checkmark.square" : "square") }
            .accessibilityAddTraits(.isToggle).accessibilityValue(updates ? "checked" : "unchecked")
    }
}

struct Entry25: View {   // radio / radiogroup
    @State private var speed = "Standard"
    var body: some View {
        HStack {
            ForEach(["Standard", "Express"], id: \.self) { s in
                Button(s) { speed = s }.accessibilityAddTraits(speed == s ? .isSelected : [])
            }
        }.accessibilityElement(children: .contain).accessibilityLabel("Delivery speed")
    }
}

struct Entry26: View {   // switch
    @State private var notify = true
    var body: some View {
        Toggle("Notifications", isOn: $notify)
    }
}

struct Entry27: View {   // textbox / searchbox
    @State private var town = ""
    @State private var query = ""
    var body: some View {
        Variant("Use TextField")
        TextField("Town", text: $town).textFieldStyle(.roundedBorder)
        Variant("Search field")
        TextField("Search", text: $query).textFieldStyle(.roundedBorder).accessibilityAddTraits(.isSearchField)
    }
}

struct Entry28: View {   // combobox / listbox / option
    @State private var country = "United Kingdom"
    var body: some View {
        Picker("Country", selection: $country) { ForEach(["United Kingdom", "Ireland", "France"], id: \.self) { Text($0) } }.pickerStyle(.menu)
    }
}

struct Entry29: View {   // slider
    @State private var brightness = 60.0
    var body: some View {
        Slider(value: $brightness, in: 0...100) { Text("Brightness") }
    }
}

struct Entry30: View {   // spinbutton
    @State private var quantity = 2
    var body: some View {
        Variant("Stepper")
        Stepper("Quantity: \(quantity)", value: $quantity, in: 1...10)
        Variant("One adjustable element")
        Text("Quantity: \(quantity)").accessibilityElement().accessibilityLabel("Quantity").accessibilityValue("\(quantity)")
            .accessibilityAdjustableAction { d in if d == .increment { quantity = min(10, quantity + 1) } else { quantity = max(1, quantity - 1) } }
    }
}

struct Entry31: View {   // progressbar
    var body: some View {
        ProgressView("Upload progress", value: 0.7)
        ProgressView("Working")
    }
}

struct Entry32: View {   // heading
    var body: some View {
        Text("Your basket").font(.headline).accessibilityAddTraits(.isHeader)
    }
}

struct Entry33: View {   // img
    var body: some View {
        Image(systemName: "bicycle").accessibilityLabel("A red bicycle leaning on a wall")
        HStack { Image(systemName: "circle.fill").accessibilityHidden(true); Text("Decorative dot before this text") }
    }
}

struct Entry34: View {   // list / listitem
    var body: some View {
        Text("3 items").font(.headline).accessibilityAddTraits(.isHeader)
        Text("Apples"); Text("Pears"); Text("Plums")
    }
}

struct Entry35: View {   // table / grid / row / cell
    var body: some View {
        Grid {
            GridRow { Text("Item").bold(); Text("Price").bold() }
            GridRow { Text("Apples"); Text("£1.20").accessibilityLabel("Price, £1.20") }
            GridRow { Text("Pears"); Text("£1.50").accessibilityLabel("Price, £1.50") }
        }.accessibilityElement(children: .contain).accessibilityLabel("Prices")
    }
}

struct Entry36: View {   // tablist / tab / tabpanel
    @State private var tab = 0
    var body: some View {
        HStack {
            ForEach(0..<2) { i in
                Button(["Summary", "Items"][i]) { tab = i }.accessibilityAddTraits(tab == i ? .isSelected : [])
            }
        }.accessibilityElement(children: .contain).accessibilityAddTraits(.isTabBar).accessibilityLabel("Order")
        Text(tab == 0 ? "Two items, £2.70" : "Apples, Pears")
    }
}

struct Entry37: View {   // menu / menuitem
    var body: some View {
        Menu("Edit") { Button("Cut") { }; Button("Copy") { }; Button("Paste") { } }
    }
}

struct Entry38: View {   // dialog / alertdialog
    @State private var showDialog = false
    @State private var showAlert = false
    var body: some View {
        Button("Open dialog") { showDialog = true }
            .sheet(isPresented: $showDialog) { VStack { Text("Edit name").font(.headline).accessibilityAddTraits(.isHeader); Button("Done") { showDialog = false } }.padding() }
        Button("Open alert dialog") { showAlert = true }
            .alert("Discard changes?", isPresented: $showAlert) { Button("Keep", role: .cancel) { }; Button("Discard", role: .destructive) { } }
    }
}

struct Entry39: View {   // alert / status
    @State private var status = ""
    var body: some View {
        Button("Save draft") { status = "Saved"; announce("Saved", priority: .low) }
        Button("Break connection") { announce("Connection lost", priority: .high) }
        Text(status)
    }
}

struct Entry40: View {   // tooltip
    @State private var showTip = false
    var body: some View {
        Button("Info") { showTip.toggle() }.accessibilityHint("Prices include VAT")
        if showTip { Text("Prices include VAT") }
    }
}

struct Entry41: View {   // group / region
    var body: some View {
        Variant("Named group that keeps its children")
        HStack { Button("Standard") { }; Button("Express") { } }.accessibilityElement(children: .contain).accessibilityLabel("Delivery options")
        Variant("Merge into one element")
        HStack { Text("Two items,"); Text("£2.70") }.accessibilityElement(children: .combine)
    }
}

struct Entry42: View {   // banner / navigation / main / contentinfo
    var body: some View {
        Text("Landmarks have no equivalent; use headings.").accessibilityAddTraits(.isHeader)
    }
}

struct Entry43: View {   // separator
    var body: some View {
        Text("Before the rule"); Divider(); Text("After the rule")
    }
}

struct Entry44: View {   // presentation / none
    var body: some View {
        Image(systemName: "square.dashed").accessibilityHidden(true)
        Text("Text after a presentational image")
    }
}
