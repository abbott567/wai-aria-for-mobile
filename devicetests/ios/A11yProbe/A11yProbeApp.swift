import SwiftUI
import UIKit

// One numbered section per entry of the mapping, in ratings-matrix order.
// Each section shows the SwiftUI line's API, and the UIKit line's API where it differs.

@main
struct A11yProbeApp: App {
    init() { Driver.startIfRequested() }
    var body: some Scene { WindowGroup { ContentView() } }
}

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                StatesSections()
                RolesSections()
            }
            .navigationTitle("A11y probe")
        }
    }
}

// MARK: - Helpers

struct Caption: View {
    let text: String
    init(_ text: String) { self.text = text }
    var body: some View { Text(text).font(.footnote).foregroundStyle(.secondary) }
}

/// Wraps any UIKit view for the UIKit lines.
struct UIKitView<V: UIView>: UIViewRepresentable {
    let make: () -> V
    func makeUIView(context: Context) -> V { make() }
    func updateUIView(_ uiView: V, context: Context) {}
}

/// A UIKit view with the .adjustable trait and increment/decrement actions (the aria-valuenow line).
final class AdjustableView: UIView {
    var level = 40
    override init(frame: CGRect) {
        super.init(frame: frame)
        isAccessibilityElement = true
        accessibilityLabel = "Volume"
        accessibilityTraits = .adjustable
        accessibilityValue = "\(level) percent"
        backgroundColor = .systemFill
    }
    required init?(coder: NSCoder) { fatalError() }
    override var intrinsicContentSize: CGSize { CGSize(width: 200, height: 24) }
    override func accessibilityIncrement() { level = min(100, level + 10); accessibilityValue = "\(level) percent" }
    override func accessibilityDecrement() { level = max(0, level - 10); accessibilityValue = "\(level) percent" }
}

/// A UIKit container with semantic-group container type and a label (the group line).
final class SemanticGroupView: UIStackView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        axis = .horizontal; spacing = 12
        for title in ["Standard", "Express"] {
            let b = UIButton(type: .system); b.setTitle(title, for: .normal); addArrangedSubview(b)
        }
        accessibilityContainerType = .semanticGroup
        accessibilityLabel = "Delivery options"
    }
    required init(coder: NSCoder) { fatalError() }
}

func uiButton(_ title: String) -> UIButton {
    let b = UIButton(type: .system); b.setTitle(title, for: .normal); return b
}

// MARK: - States and properties

struct StatesSections: View {
    @State private var expanded = false
    @State private var agreed = true
    @State private var pressed = true
    @State private var basket = 0
    @State private var showModal = false
    @State private var volume = 40
    @State private var showFilters = false
    @State private var email = "craig@"
    @State private var postcode = ""
    @State private var name = ""

    var body: some View {
        Section("1. aria-label") {
            Caption("Icon button named with accessibilityLabel")
            Button { } label: { Image(systemName: "magnifyingglass") }.accessibilityLabel("Search")
        }
        Section("2. aria-labelledby") {
            Caption("SwiftUI: accessibilityLabeledPair, and LabeledContent")
            HStack {
                Text("Postcode").accessibilityLabeledPair(role: .label, id: "pc", in: pairNS)
                TextField("", text: $postcode).textFieldStyle(.roundedBorder)
                    .accessibilityLabeledPair(role: .content, id: "pc", in: pairNS)
            }
            LabeledContent("Postcode (LabeledContent)") { TextField("", text: $postcode).textFieldStyle(.roundedBorder) }
            Caption("UIKit: label concatenated into accessibilityLabel")
            UIKitView { let t = UITextField(); t.borderStyle = .roundedRect; t.accessibilityLabel = "Postcode"; return t }
        }
        Section("3. aria-describedby") {
            Caption("SwiftUI: accessibilityHint, then accessibilityCustomContent")
            Button("Open report (hint)") { }.accessibilityHint("Opens in a new window")
            Button("Open report (custom content)") { }.accessibilityCustomContent("Note", "Opens in a new window", importance: .high)
        }
        Section("4. aria-hidden") {
            Caption("Decorative star hidden, then visible text")
            HStack { Image(systemName: "star.fill").accessibilityHidden(true); Text("Featured item") }
            Caption("UIKit: isAccessibilityElement = false")
            UIKitView { let v = UIImageView(image: UIImage(systemName: "star.fill")); v.isAccessibilityElement = false; return v }
        }
        Section("5. aria-expanded") {
            Caption("SwiftUI: accessibilityValue Expanded / Collapsed")
            Button("Show details") { expanded.toggle() }.accessibilityValue(expanded ? "Expanded" : "Collapsed")
            if expanded { Text("Delivery takes 3 to 5 days.") }
        }
        Section("6. aria-checked") {
            Caption("SwiftUI: isToggle trait + value (iOS 17)")
            Button { agreed.toggle() } label: { Label("Agree to terms", systemImage: agreed ? "checkmark.square" : "square") }
                .accessibilityAddTraits(.isToggle).accessibilityValue(agreed ? "checked" : "unchecked")
            Caption("UIKit: toggleButton trait + value (iOS 17)")
            UIKitView { let b = uiButton("Agree to terms"); b.accessibilityTraits = [.toggleButton]; b.accessibilityValue = "checked"; b.addAction(UIAction { _ in b.accessibilityValue = b.accessibilityValue == "checked" ? "unchecked" : "checked" }, for: .touchUpInside); return b }
            Caption("Mixed: no iOS state, value text only")
            Button { } label: { Label("Select all", systemImage: "minus.square") }.accessibilityAddTraits(.isToggle).accessibilityValue("mixed")
        }
        Section("7. aria-selected") {
            Caption("isSelected trait on the first of two")
            HStack {
                Text("Inbox").padding(6).background(.blue.opacity(0.2)).accessibilityAddTraits([.isButton, .isSelected])
                Text("Sent").padding(6).accessibilityAddTraits(.isButton)
            }
        }
        Section("8. aria-pressed") {
            Caption("isToggle trait + value On / Off (iOS 17)")
            Button("Bold") { pressed.toggle() }.accessibilityAddTraits(.isToggle).accessibilityValue(pressed ? "On" : "Off")
        }
        Section("9. aria-disabled") {
            Caption("disabled(true)")
            Button("Submit") { }.disabled(true)
            Caption("UIKit: isEnabled = false")
            UIKitView { let b = uiButton("Submit"); b.isEnabled = false; return b }
        }
        Section("10. aria-current") {
            Caption("isSelected trait on the current page link")
            HStack { Text("Home").accessibilityAddTraits([.isLink, .isSelected]); Text("Orders").accessibilityAddTraits(.isLink); Text("Account").accessibilityAddTraits(.isLink) }
        }
        Section("11. aria-busy") {
            Caption("No API; updatesFrequently trait as the nearest thing")
            Text("Loading results").accessibilityAddTraits(.updatesFrequently)
        }
        Section("12. aria-invalid + aria-errormessage") {
            Caption("No API; error in the value, announced on appearance")
            TextField("Email", text: $email).textFieldStyle(.roundedBorder)
                .accessibilityValue("\(email), invalid, enter an email address in the correct format")
            Text("Enter an email address in the correct format").foregroundStyle(.red).font(.footnote)
        }
        Section("13. aria-live") {
            Caption("AccessibilityNotification.Announcement on change, polite priority")
            Button("Add item") {
                basket += 1
                var s = AttributedString("\(basket) items in basket"); s.accessibilitySpeechAnnouncementPriority = .low
                AccessibilityNotification.Announcement(s).post()
            }
            Text("\(basket) items in basket")
            Caption("UIKit: UIAccessibility.post(.announcement)")
            UIKitView { let b = uiButton("Announce (UIKit)"); b.addAction(UIAction { _ in UIAccessibility.post(notification: .announcement, argument: "Item added") }, for: .touchUpInside); return b }
        }
        Section("14. aria-modal") {
            Caption("A sheet is modal already; custom overlays use the isModal trait")
            Button("Delete item") { showModal = true }
                .sheet(isPresented: $showModal) {
                    VStack(spacing: 16) {
                        Text("Delete this item?").font(.headline).accessibilityAddTraits(.isHeader)
                        Text("This cannot be undone.")
                        HStack { Button("Cancel") { showModal = false }; Button("Delete") { showModal = false } }
                    }.padding().accessibilityAddTraits(.isModal)
                }
        }
        Section("15. aria-valuenow / valuemin / valuemax / valuetext") {
            Caption("SwiftUI: accessibilityValue + accessibilityAdjustableAction")
            Rectangle().fill(.gray.opacity(0.3)).frame(height: 8)
                .overlay(alignment: .leading) { Rectangle().fill(.blue).frame(width: CGFloat(volume) * 2, height: 8) }
                .accessibilityElement().accessibilityLabel("Volume").accessibilityValue("\(volume) percent")
                .accessibilityAdjustableAction { d in if d == .increment { volume = min(100, volume + 10) } else { volume = max(0, volume - 10) } }
            Caption("UIKit: adjustable trait + accessibilityIncrement / Decrement")
            UIKitView { AdjustableView() }
        }
        Section("16. aria-haspopup") {
            Caption("No API; system Menu says pop-up button, custom uses a hint")
            Menu("Options (system Menu)") { Button("Rename") { }; Button("Delete") { } }
            Button("Options (custom, hint)") { }.accessibilityHint("Opens a menu")
        }
        Section("17. aria-level") {
            Caption("accessibilityHeading(.h2), then the plain isHeader trait")
            Text("Delivery").font(.title3).accessibilityHeading(.h2)
            Text("Returns").font(.title3).accessibilityAddTraits(.isHeader)
        }
        Section("18. aria-posinset / aria-setsize") {
            Caption("No API; three plain rows")
            Text("Apples"); Text("Pears"); Text("Plums")
        }
        Section("19. aria-required") {
            Caption("No API; required in the label")
            TextField("Name (required)", text: $name).textFieldStyle(.roundedBorder)
        }
        Section("20. aria-roledescription") {
            Caption("No API; the word slide put in the label")
            Text("Welcome to the tour").accessibilityLabel("Welcome, slide")
        }
        Section("21. aria-controls / aria-owns / aria-flowto") {
            Caption("No relationship; accessibilitySortPriority orders reading")
            Button("Toggle filters") { showFilters.toggle() }.accessibilitySortPriority(2)
            if showFilters { Text("Filter panel content").accessibilitySortPriority(1) }
        }
    }
    @Namespace private var pairNS
}

// MARK: - Roles

struct RolesSections: View {
    @State private var updates = true
    @State private var speed = "Standard"
    @State private var notify = true
    @State private var town = ""
    @State private var query = ""
    @State private var country = "United Kingdom"
    @State private var brightness = 60.0
    @State private var quantity = 2
    @State private var tab = 0
    @State private var showDialog = false
    @State private var showAlert = false
    @State private var status = ""

    var body: some View {
        Section("22. button") { Button("Save") { } }
        Section("23. link") {
            Link("Delivery policy", destination: URL(string: "https://example.com")!)
            Text("Read the [delivery policy](https://example.com).")
        }
        Section("24. checkbox") {
            Caption("No checkbox role; Toggle, then isToggle trait")
            Toggle("Send me updates (Toggle)", isOn: $updates)
            Button { updates.toggle() } label: { Label("Send me updates", systemImage: updates ? "checkmark.square" : "square") }
                .accessibilityAddTraits(.isToggle).accessibilityValue(updates ? "checked" : "unchecked")
        }
        Section("25. radio / radiogroup") {
            Caption("No radio role; isSelected on the chosen one, group by contain + label")
            HStack {
                ForEach(["Standard", "Express"], id: \.self) { s in
                    Button(s) { speed = s }.accessibilityAddTraits(speed == s ? .isSelected : [])
                }
            }.accessibilityElement(children: .contain).accessibilityLabel("Delivery speed")
        }
        Section("26. switch") {
            Toggle("Notifications", isOn: $notify)
            Caption("UIKit: UISwitch")
            UIKitView { let s = UISwitch(); s.isOn = true; s.accessibilityLabel = "Notifications (UIKit)"; return s }
        }
        Section("27. textbox / searchbox") {
            TextField("Town", text: $town).textFieldStyle(.roundedBorder)
            TextField("Search", text: $query).textFieldStyle(.roundedBorder).accessibilityAddTraits(.isSearchField)
            Caption("UIKit: UISearchBar")
            UIKitView { let s = UISearchBar(); s.placeholder = "Search (UIKit)"; return s }
        }
        Section("28. combobox / listbox / option") {
            Caption("Picker with menu style")
            Picker("Country", selection: $country) { ForEach(["United Kingdom", "Ireland", "France"], id: \.self) { Text($0) } }.pickerStyle(.menu)
        }
        Section("29. slider") {
            Slider(value: $brightness, in: 0...100) { Text("Brightness") }
            Caption("UIKit: UISlider")
            UIKitView { let s = UISlider(); s.value = 0.6; s.accessibilityLabel = "Brightness (UIKit)"; return s }
        }
        Section("30. spinbutton") {
            Stepper("Quantity: \(quantity)", value: $quantity, in: 1...10)
        }
        Section("31. progressbar") {
            ProgressView("Upload", value: 0.7)
            ProgressView("Working")
            Caption("UIKit: UIProgressView")
            UIKitView { let p = UIProgressView(progressViewStyle: .default); p.progress = 0.7; p.accessibilityLabel = "Upload (UIKit)"; return p }
        }
        Section("32. heading") { Text("Your basket").font(.headline).accessibilityAddTraits(.isHeader) }
        Section("33. img") {
            Image(systemName: "bicycle").accessibilityLabel("A red bicycle leaning on a wall")
            HStack { Image(systemName: "circle.fill").accessibilityHidden(true); Text("Decorative dot before this text") }
        }
        Section("34. list / listitem") {
            Caption("VoiceOver has no list announcement; three rows")
            Text("Apples"); Text("Pears"); Text("Plums")
        }
        Section("35. table / grid / row / cell") {
            Caption("No table role; grid grouped with contain + label")
            Grid {
                GridRow { Text("Item").bold(); Text("Price").bold() }
                GridRow { Text("Apples"); Text("£1.20") }
                GridRow { Text("Pears"); Text("£1.50") }
            }.accessibilityElement(children: .contain).accessibilityLabel("Prices")
        }
        Section("36. tablist / tab / tabpanel") {
            Caption("isTabBar on the container (iOS 17), isSelected on the tab")
            HStack {
                ForEach(0..<2) { i in
                    Button(["Summary", "Items"][i]) { tab = i }.accessibilityAddTraits(tab == i ? .isSelected : [])
                }
            }.accessibilityElement(children: .contain).accessibilityAddTraits(.isTabBar).accessibilityLabel("Order")
            Text(tab == 0 ? "Two items, £2.70" : "Apples, Pears")
        }
        Section("37. menu / menuitem") {
            Menu("Edit") { Button("Cut") { }; Button("Copy") { }; Button("Paste") { } }
        }
        Section("38. dialog / alertdialog") {
            Button("Open dialog") { showDialog = true }
                .sheet(isPresented: $showDialog) { VStack { Text("Edit name").font(.headline).accessibilityAddTraits(.isHeader); Button("Done") { showDialog = false } }.padding() }
            Button("Open alert dialog") { showAlert = true }
                .alert("Discard changes?", isPresented: $showAlert) { Button("Keep", role: .cancel) { }; Button("Discard", role: .destructive) { } }
        }
        Section("39. alert / status") {
            Caption("No roles; announcements with high and low priority")
            Button("Save draft") {
                status = "Saved"
                var s = AttributedString("Saved"); s.accessibilitySpeechAnnouncementPriority = .low
                AccessibilityNotification.Announcement(s).post()
            }
            Button("Break connection") {
                var s = AttributedString("Connection lost"); s.accessibilitySpeechAnnouncementPriority = .high
                AccessibilityNotification.Announcement(s).post()
            }
            Text(status)
        }
        Section("40. tooltip") {
            Caption("No tooltip; the text goes in the hint")
            Button("Info") { }.accessibilityHint("Prices include VAT")
        }
        Section("41. group / region") {
            Caption("contain keeps children; combine merges them")
            HStack { Button("Standard") { }; Button("Express") { } }.accessibilityElement(children: .contain).accessibilityLabel("Delivery options")
            HStack { Text("Two items,"); Text("£2.70") }.accessibilityElement(children: .combine).accessibilityLabel("Basket summary")
            Caption("UIKit: accessibilityContainerType = .semanticGroup")
            UIKitView { SemanticGroupView() }
        }
        Section("42. banner / navigation / main / contentinfo") {
            Caption("No landmarks on iOS; nothing to hear here")
            Text("Landmarks have no equivalent.")
        }
        Section("43. separator") {
            Text("Before the rule"); Divider(); Text("After the rule")
        }
        Section("44. presentation / none") {
            Caption("accessibilityHidden, and children: .ignore")
            Image(systemName: "square.dashed").accessibilityHidden(true)
            Text("Text after a presentational image")
        }
    }
}
