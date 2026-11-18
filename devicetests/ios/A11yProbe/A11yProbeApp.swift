import SwiftUI
import UIKit

// Every section implements the options its entry page recommends, for SwiftUI and for UIKit
// (the "(UIKit)" items), and nothing else. Numbering follows the ratings matrix.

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

/// Wraps any UIKit view for the UIKit options.
struct UIKitView<V: UIView>: UIViewRepresentable {
    let make: () -> V
    func makeUIView(context: Context) -> V { make() }
    func updateUIView(_ uiView: V, context: Context) {}
}

func uiButton(_ title: String, _ action: ((UIButton) -> Void)? = nil) -> UIButton {
    let b = UIButton(type: .system); b.setTitle(title, for: .normal)
    if let action { b.addAction(UIAction { _ in action(b) }, for: .touchUpInside) }
    return b
}

enum AnnouncementPriority { case high, low, normal }

/// SwiftUI: post an announcement a moment after the tap. Posted synchronously inside the button's action, a
/// low-priority announcement was lost under VoiceOver's own re-reading of the button (iOS 27.0.1, 18 Nov 2026, by ear).
func announce(_ text: String, priority: AnnouncementPriority = .normal, after delay: TimeInterval = 1.0) {
    var s = AttributedString(text)
    switch priority {
    case .high: s.accessibilitySpeechAnnouncementPriority = .high
    case .low: s.accessibilitySpeechAnnouncementPriority = .low
    case .normal: break
    }
    DispatchQueue.main.asyncAfter(deadline: .now() + delay) { AccessibilityNotification.Announcement(s).post() }
}

/// UIKit: the .adjustable trait with increment and decrement (aria-valuenow).
final class AdjustableView: UIView {
    var level = 40
    override init(frame: CGRect) {
        super.init(frame: frame)
        isAccessibilityElement = true; accessibilityLabel = "Volume (UIKit)"; accessibilityTraits = .adjustable
        accessibilityValue = "\(level) percent"; backgroundColor = .systemFill
    }
    required init?(coder: NSCoder) { fatalError() }
    override var intrinsicContentSize: CGSize { CGSize(width: 200, height: 24) }
    override func accessibilityIncrement() { level = min(100, level + 10); accessibilityValue = "\(level) percent" }
    override func accessibilityDecrement() { level = max(0, level - 10); accessibilityValue = "\(level) percent" }
}

/// UIKit: a container with the semantic-group type and a label, keeping its children (group, radio).
final class SemanticGroupView: UIStackView {
    init(label: String, titles: [String], selectedFirst: Bool = false) {
        super.init(frame: .zero)
        axis = .horizontal; spacing = 12
        for (i, t) in titles.enumerated() {
            let b = uiButton(t) { b in self.arrangedSubviews.forEach { ($0 as? UIButton)?.accessibilityTraits.remove(.selected) }; b.accessibilityTraits.insert(.selected) }
            if selectedFirst && i == 0 { b.accessibilityTraits.insert(.selected) }
            addArrangedSubview(b)
        }
        accessibilityContainerType = .semanticGroup; accessibilityLabel = label
    }
    required init(coder: NSCoder) { fatalError() }
}

/// UIKit: a container with the .tabBar trait (tablist).
final class TabBarView: UIStackView {
    init(titles: [String]) {
        super.init(frame: .zero)
        axis = .horizontal; spacing = 12
        for (i, t) in titles.enumerated() {
            let b = uiButton(t) { b in self.arrangedSubviews.forEach { ($0 as? UIButton)?.accessibilityTraits.remove(.selected) }; b.accessibilityTraits.insert(.selected) }
            if i == 0 { b.accessibilityTraits.insert(.selected) }
            addArrangedSubview(b)
        }
        isAccessibilityElement = false; accessibilityTraits = .tabBar; accessibilityLabel = "Order (UIKit)"
    }
    required init(coder: NSCoder) { fatalError() }
}

/// UIKit: custom content with high importance (aria-describedby).
final class CustomContentButton: UIButton, AXCustomContentProvider {
    var accessibilityCustomContent: [AXCustomContent]! = [{ let c = AXCustomContent(label: "Note", value: "Opens in a new window"); c.importance = .high; return c }()]
}

/// UIKit: a disabled custom element with the .notEnabled trait (aria-disabled).
final class NotEnabledLabel: UILabel {
    override init(frame: CGRect) { super.init(frame: frame); text = "Submit (UIKit, custom)"; isAccessibilityElement = true; accessibilityTraits = [.button, .notEnabled] }
    required init?(coder: NSCoder) { fatalError() }
}

/// UIKit: a text field whose value carries the error (aria-invalid).
final class InvalidTextField: UITextField {
    override init(frame: CGRect) { super.init(frame: frame); borderStyle = .roundedRect; text = "craig@"; accessibilityLabel = "Email (UIKit)"; accessibilityValue = "craig@, invalid, enter an email address in the correct format" }
    required init?(coder: NSCoder) { fatalError() }
}

func presentAlert(from view: UIView, title: String, cancel: String = "Cancel", confirm: String = "Delete") {
    let alert = UIAlertController(title: title, message: "This cannot be undone.", preferredStyle: .alert)
    alert.addAction(UIAlertAction(title: cancel, style: .cancel)); alert.addAction(UIAlertAction(title: confirm, style: .destructive))
    view.window?.rootViewController?.topMost.present(alert, animated: true)
}

/// UIKit: a custom popup for aria-haspopup, as an action sheet.
func presentSheet(from view: UIView, actions: [String]) {
    let sheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
    actions.forEach { sheet.addAction(UIAlertAction(title: $0, style: .default)) }
    sheet.addAction(UIAlertAction(title: "Cancel", style: .cancel))
    view.window?.rootViewController?.topMost.present(sheet, animated: true)
}

/// UIKit: post an announcement a moment after the tap. Posted synchronously inside the button's action, the
/// announcement reached VoiceOver's Caption Panel but was never spoken (iOS 26, 13 Oct 2026, by ear).
func postAnnouncementLater(_ text: String, polite: Bool, after delay: TimeInterval = 1.0) {
    DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
        let s = NSAttributedString(string: text, attributes: polite ? [.accessibilitySpeechQueueAnnouncement: true] : [:])
        UIAccessibility.post(notification: .announcement, argument: s)
    }
}

// The three components below each own a UIButton and a UILabel that the SwiftUI sections host as two separate
// views. Arranged together in a vertical UIStackView inside one hosted view, VoiceOver landed on the label but
// would not land on the button (iOS 27.0.1, 18 Nov 2026, by ear).

/// UIKit: a button and a label whose text changes, announced politely (aria-live).
final class LiveRegion: ObservableObject {
    private var count = 0
    let label = UILabel()
    private(set) lazy var button: UIButton = uiButton("Add item (UIKit)") { [weak self] _ in
        guard let self else { return }
        count += 1; label.text = "\(count) items in basket (UIKit)"
        postAnnouncementLater(label.text ?? "", polite: true)
    }
    init() { label.text = "0 items in basket (UIKit)" }
}

/// UIKit: a button that shows a message and announces it assertively (role=alert).
final class AlertMessage: ObservableObject {
    @Published var shown = false
    let label = UILabel()
    private(set) lazy var button: UIButton = uiButton("Break connection (UIKit)") { [weak self] _ in
        guard let self else { return }
        label.text = "Connection lost"; shown = true
        postAnnouncementLater("Connection lost", polite: false)
    }
}

/// UIKit: a button whose tooltip text is in the hint, and is also revealed on tap (role=tooltip).
final class Tooltip: ObservableObject {
    @Published var shown = false
    let label = UILabel()
    private(set) lazy var button: UIButton = {
        let b = uiButton("Info (UIKit)") { [weak self] _ in self?.shown.toggle() }
        b.accessibilityHint = "Prices include VAT"
        return b
    }()
    init() { label.text = "Prices include VAT" }
}

extension UIViewController { var topMost: UIViewController { presentedViewController?.topMost ?? self } }

// MARK: - States and properties

struct StatesSections: View {
    @State private var expanded = false
    @State private var agreed = true
    @State private var pressed = true
    @State private var basket = 0
    @StateObject private var liveRegionUIKit = LiveRegion()
    @State private var showModal = false
    @State private var volume = 40
    @State private var showFilters = false
    @State private var email = "craig@"
    @State private var emailInvalid = false
    @State private var postcode = ""
    @State private var name = ""
    @State private var loading = "Not started"
    @State private var inbox = 0
    @AccessibilityFocusState private var filtersFocused: Bool
    @Namespace private var pairNS

    var body: some View {
        Section("1. aria-label") {
            Button { } label: { Image(systemName: "magnifyingglass") }.accessibilityLabel("Search")
            UIKitView { let b = UIButton(type: .system); b.setImage(UIImage(systemName: "magnifyingglass"), for: .normal); b.accessibilityLabel = "Search (UIKit)"; return b }
        }
        Section("2. aria-labelledby") {
            HStack {
                Text("Postcode").accessibilityLabeledPair(role: .label, id: "pc", in: pairNS)
                TextField("", text: $postcode).textFieldStyle(.roundedBorder).accessibilityLabeledPair(role: .content, id: "pc", in: pairNS)
            }
            LabeledContent("Postcode (LabeledContent)") { TextField("", text: $postcode).textFieldStyle(.roundedBorder) }
            UIKitView { let t = UITextField(); t.borderStyle = .roundedRect; t.accessibilityLabel = "Postcode (UIKit)"; return t }
        }
        Section("3. aria-describedby") {
            Button("Open report (hint)") { }.accessibilityHint("Opens in a new window")
            Button("Open report (custom content)") { }.accessibilityCustomContent("Note", "Opens in a new window", importance: .high)
            UIKitView { let b = uiButton("Open report (UIKit, hint)"); b.accessibilityHint = "Opens in a new window"; return b }
            UIKitView { let b = CustomContentButton(type: .system); b.setTitle("Open report (UIKit, custom content)", for: .normal); return b }
        }
        Section("4. aria-hidden") {
            HStack { Image(systemName: "star.fill").accessibilityHidden(true); Text("Featured item") }
            UIKitView { let v = UIImageView(image: UIImage(systemName: "star.fill")); v.isAccessibilityElement = false; return v }
        }
        Section("5. aria-expanded") {
            Button("Show details") { expanded.toggle() }.accessibilityValue(expanded ? "Expanded" : "Collapsed")
            if expanded { Text("Delivery takes 3 to 5 days.") }
            UIKitView { let b = uiButton("Show details (UIKit)") { b in b.accessibilityValue = b.accessibilityValue == "Expanded" ? "Collapsed" : "Expanded" }; b.accessibilityValue = "Collapsed"; return b }
        }
        Section("6. aria-checked") {
            Button { agreed.toggle() } label: { Label("Agree to terms", systemImage: agreed ? "checkmark.square" : "square") }
                .accessibilityAddTraits(.isToggle).accessibilityValue(agreed ? "checked" : "unchecked")
            Button { } label: { Label("Select all", systemImage: "minus.square") }.accessibilityAddTraits(.isToggle).accessibilityValue("mixed")
            UIKitView { let b = uiButton("Agree to terms (UIKit)") { b in b.accessibilityValue = b.accessibilityValue == "checked" ? "unchecked" : "checked" }; b.accessibilityTraits = [.toggleButton]; b.accessibilityValue = "checked"; return b }
            UIKitView { let b = uiButton("Agree to terms (UIKit, before iOS 17)") { b in b.accessibilityValue = b.accessibilityValue == "checked" ? "unchecked" : "checked" }; b.accessibilityTraits = [.button]; b.accessibilityValue = "checked"; return b }
        }
        Section("7. aria-selected") {
            HStack {
                ForEach(0..<2) { i in
                    Button(["Inbox", "Sent"][i]) { inbox = i }.accessibilityAddTraits(inbox == i ? .isSelected : [])
                }
            }
            UIKitView { SemanticGroupView(label: "Folders (UIKit)", titles: ["Inbox", "Sent"], selectedFirst: true) }
        }
        Section("8. aria-pressed") {
            Button("Bold") { pressed.toggle() }.accessibilityAddTraits(.isToggle).accessibilityValue(pressed ? "On" : "Off")
            UIKitView { let b = uiButton("Bold (UIKit)") { b in b.accessibilityValue = b.accessibilityValue == "On" ? "Off" : "On" }; b.accessibilityTraits = [.toggleButton]; b.accessibilityValue = "On"; return b }
        }
        Section("9. aria-disabled") {
            Button("Submit") { }.disabled(true)
            UIKitView { let b = uiButton("Submit (UIKit)"); b.isEnabled = false; return b }
            UIKitView { NotEnabledLabel() }
        }
        Section("10. aria-current") {
            HStack { Text("Home").accessibilityAddTraits([.isLink, .isSelected]); Text("Orders").accessibilityAddTraits(.isLink); Text("Account").accessibilityAddTraits(.isLink) }
            UIKitView { let b = uiButton("Home (UIKit)"); b.accessibilityTraits = [.link, .selected]; return b }
        }
        Section("11. aria-busy") {
            Button("Load results") {
                loading = "Loading results"
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) { loading = "3 results loaded"; announce("Results loaded") }
            }
            Text(loading)
        }
        Section("12. aria-invalid + aria-errormessage") {
            TextField("Email", text: $email).textFieldStyle(.roundedBorder)
                .accessibilityValue(emailInvalid ? "\(email), invalid, enter an email address in the correct format" : email)
            if emailInvalid { Text("Enter an email address in the correct format").foregroundStyle(.red).font(.footnote) }
            Button("Validate") {
                emailInvalid = !email.contains("@") || email.hasSuffix("@")
                if emailInvalid { announce("Enter an email address in the correct format") }
            }
            UIKitView { InvalidTextField() }
        }
        Section("13. aria-live") {
            Button("Add item") { basket += 1; announce("\(basket) items in basket", priority: .low) }
            Text("\(basket) items in basket")
            UIKitView { liveRegionUIKit.button }
            UIKitView { liveRegionUIKit.label }
        }
        Section("14. aria-modal") {
            Button("Delete item") { showModal = true }
                .sheet(isPresented: $showModal) {
                    VStack(spacing: 16) {
                        Text("Delete this item?").font(.headline).accessibilityAddTraits(.isHeader)
                        Text("This cannot be undone.")
                        HStack { Button("Cancel") { showModal = false }; Button("Delete") { showModal = false } }
                    }.padding().accessibilityAddTraits(.isModal)
                }
            UIKitView { uiButton("Delete item (UIKit)") { b in presentAlert(from: b, title: "Delete this item?") } }
        }
        Section("15. aria-valuenow / valuemin / valuemax / valuetext") {
            Rectangle().fill(.gray.opacity(0.3)).frame(height: 8)
                .overlay(alignment: .leading) { Rectangle().fill(.blue).frame(width: CGFloat(volume) * 2, height: 8) }
                .accessibilityElement().accessibilityLabel("Volume").accessibilityValue("\(volume) percent")
                .accessibilityAdjustableAction { d in if d == .increment { volume = min(100, volume + 10) } else { volume = max(0, volume - 10) } }
            UIKitView { AdjustableView() }
        }
        Section("16. aria-haspopup") {
            Menu("Options") { Button("Rename") { }; Button("Delete") { } }
            Button("Options (hint)") { }.accessibilityHint("Opens a menu")
            UIKitView { let b = uiButton("Options (UIKit)"); b.menu = UIMenu(children: [UIAction(title: "Rename") { _ in }, UIAction(title: "Delete") { _ in }]); b.showsMenuAsPrimaryAction = true; return b }
            UIKitView { let b = uiButton("Options (UIKit, hint)") { b in presentSheet(from: b, actions: ["Rename", "Delete"]) }; b.accessibilityHint = "Opens a menu"; return b }
        }
        Section("17. aria-level") {
            Text("Delivery").font(.title3).accessibilityAddTraits(.isHeader).accessibilityHeading(.h2)
            UIKitView { let l = UILabel(); l.text = "Returns (UIKit)"; l.font = .preferredFont(forTextStyle: .title3); l.accessibilityTraits = .header; return l }
        }
        Section("18. aria-posinset / aria-setsize") {
            ForEach(Array(["Apples", "Pears", "Plums"].enumerated()), id: \.offset) { i, t in Text(t).accessibilityLabel("\(t), \(i + 1) of 3") }
        }
        Section("19. aria-required") {
            TextField("Name (required)", text: $name).textFieldStyle(.roundedBorder)
        }
        Section("20. aria-roledescription") {
            Text("Welcome to the tour").accessibilityLabel("Welcome to the tour, slide")
        }
        Section("21. aria-controls / aria-owns / aria-flowto") {
            Button("Toggle filters") { showFilters.toggle(); if showFilters { DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { filtersFocused = true } } }.accessibilitySortPriority(2)
            if showFilters { Text("Filter panel content").accessibilitySortPriority(1).accessibilityFocused($filtersFocused) }
        }
    }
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
    @State private var showTip = false
    @State private var status = ""
    @StateObject private var alertUIKit = AlertMessage()
    @StateObject private var tooltipUIKit = Tooltip()

    var body: some View {
        Section("22. button") {
            Button("Save") { }
            UIKitView { uiButton("Save (UIKit)") }
        }
        Section("23. link") {
            Link("Delivery policy", destination: URL(string: "https://example.com")!)
            Text("Read the [delivery policy](https://example.com).")
            UIKitView { let b = uiButton("Delivery policy (UIKit)"); b.accessibilityTraits = .link; return b }
        }
        Section("24. checkbox") {
            Toggle("Send me updates (Toggle)", isOn: $updates)
            Button { updates.toggle() } label: { Label("Send me updates", systemImage: updates ? "checkmark.square" : "square") }
                .accessibilityAddTraits(.isToggle).accessibilityValue(updates ? "checked" : "unchecked")
            UIKitView { let b = uiButton("Send me updates (UIKit)") { b in b.accessibilityValue = b.accessibilityValue == "checked" ? "unchecked" : "checked" }; b.accessibilityTraits = [.toggleButton]; b.accessibilityValue = "checked"; return b }
        }
        Section("25. radio / radiogroup") {
            HStack {
                ForEach(["Standard", "Express"], id: \.self) { s in
                    Button(s) { speed = s }.accessibilityAddTraits(speed == s ? .isSelected : [])
                }
            }.accessibilityElement(children: .contain).accessibilityLabel("Delivery speed")
            UIKitView { SemanticGroupView(label: "Delivery speed (UIKit)", titles: ["Standard", "Express"], selectedFirst: true) }
        }
        Section("26. switch") {
            Toggle("Notifications", isOn: $notify)
            UIKitView { let s = UISwitch(); s.isOn = true; s.accessibilityLabel = "Notifications (UIKit)"; return s }
        }
        Section("27. textbox / searchbox") {
            TextField("Town", text: $town).textFieldStyle(.roundedBorder)
            TextField("Search", text: $query).textFieldStyle(.roundedBorder).accessibilityAddTraits(.isSearchField)
            UIKitView { let t = UITextField(); t.borderStyle = .roundedRect; t.accessibilityLabel = "Town (UIKit)"; return t }
            UIKitView { let s = UISearchBar(); s.placeholder = "Search (UIKit)"; return s }
        }
        Section("28. combobox / listbox / option") {
            Picker("Country", selection: $country) { ForEach(["United Kingdom", "Ireland", "France"], id: \.self) { Text($0) } }.pickerStyle(.menu)
            UIKitView { let b = uiButton("Country: United Kingdom (UIKit)"); b.menu = UIMenu(children: ["United Kingdom", "Ireland", "France"].map { UIAction(title: $0, state: $0 == "United Kingdom" ? .on : .off) { _ in } }); b.showsMenuAsPrimaryAction = true; return b }
        }
        Section("29. slider") {
            Slider(value: $brightness, in: 0...100) { Text("Brightness") }
            UIKitView { let s = UISlider(); s.value = 0.6; s.accessibilityLabel = "Brightness (UIKit)"; return s }
        }
        Section("30. spinbutton") {
            Stepper("Quantity: \(quantity)", value: $quantity, in: 1...10)
            Text("Quantity: \(quantity) (adjustable)").accessibilityElement().accessibilityLabel("Quantity").accessibilityValue("\(quantity)")
                .accessibilityAdjustableAction { d in if d == .increment { quantity = min(10, quantity + 1) } else { quantity = max(1, quantity - 1) } }
            UIKitView { let s = UIStepper(); s.value = 2; s.minimumValue = 1; s.maximumValue = 10; s.accessibilityLabel = "Quantity (UIKit)"; return s }
        }
        Section("31. progressbar") {
            ProgressView("Upload progress", value: 0.7)
            ProgressView("Working")
            UIKitView { let p = UIProgressView(progressViewStyle: .default); p.progress = 0.7; p.accessibilityLabel = "Upload progress (UIKit)"; return p }
        }
        Section("32. heading") {
            Text("Your basket").font(.headline).accessibilityAddTraits(.isHeader)
            UIKitView { let l = UILabel(); l.text = "Your basket (UIKit)"; l.font = .preferredFont(forTextStyle: .headline); l.accessibilityTraits = .header; return l }
        }
        Section("33. img") {
            Image(systemName: "bicycle").accessibilityLabel("A red bicycle leaning on a wall")
            HStack { Image(systemName: "circle.fill").accessibilityHidden(true); Text("Decorative dot before this text") }
            UIKitView { let v = UIImageView(image: UIImage(systemName: "bicycle")); v.isAccessibilityElement = true; v.accessibilityLabel = "A red bicycle leaning on a wall (UIKit)"; return v }
        }
        Section("34. list / listitem") {
            Text("3 items").font(.headline).accessibilityAddTraits(.isHeader)
            Text("Apples"); Text("Pears"); Text("Plums")
        }
        Section("35. table / grid / row / cell") {
            Grid {
                GridRow { Text("Item").bold(); Text("Price").bold() }
                GridRow { Text("Apples"); Text("£1.20").accessibilityLabel("Price, £1.20") }
                GridRow { Text("Pears"); Text("£1.50").accessibilityLabel("Price, £1.50") }
            }.accessibilityElement(children: .contain).accessibilityLabel("Prices")
        }
        Section("36. tablist / tab / tabpanel") {
            HStack {
                ForEach(0..<2) { i in
                    Button(["Summary", "Items"][i]) { tab = i }.accessibilityAddTraits(tab == i ? .isSelected : [])
                }
            }.accessibilityElement(children: .contain).accessibilityAddTraits(.isTabBar).accessibilityLabel("Order")
            Text(tab == 0 ? "Two items, £2.70" : "Apples, Pears")
            UIKitView { TabBarView(titles: ["Summary", "Items"]) }
        }
        Section("37. menu / menuitem") {
            Menu("Edit") { Button("Cut") { }; Button("Copy") { }; Button("Paste") { } }
            UIKitView { let b = uiButton("Edit (UIKit)"); b.menu = UIMenu(children: ["Cut", "Copy", "Paste"].map { UIAction(title: $0) { _ in } }); b.showsMenuAsPrimaryAction = true; return b }
        }
        Section("38. dialog / alertdialog") {
            Button("Open dialog") { showDialog = true }
                .sheet(isPresented: $showDialog) { VStack { Text("Edit name").font(.headline).accessibilityAddTraits(.isHeader); Button("Done") { showDialog = false } }.padding() }
            Button("Open alert dialog") { showAlert = true }
                .alert("Discard changes?", isPresented: $showAlert) { Button("Keep", role: .cancel) { }; Button("Discard", role: .destructive) { } }
            UIKitView { uiButton("Open alert dialog (UIKit)") { b in presentAlert(from: b, title: "Discard changes?", cancel: "Keep", confirm: "Discard") } }
        }
        Section("39. alert / status") {
            Button("Save draft") { status = "Saved"; announce("Saved", priority: .low) }
            Button("Break connection") { announce("Connection lost", priority: .high) }
            Text(status)
            UIKitView { alertUIKit.button }
            if alertUIKit.shown { UIKitView { alertUIKit.label } }
        }
        Section("40. tooltip") {
            Button("Info") { showTip.toggle() }.accessibilityHint("Prices include VAT")
            if showTip { Text("Prices include VAT") }
            UIKitView { tooltipUIKit.button }
            if tooltipUIKit.shown { UIKitView { tooltipUIKit.label } }
        }
        Section("41. group / region") {
            HStack { Button("Standard") { }; Button("Express") { } }.accessibilityElement(children: .contain).accessibilityLabel("Delivery options")
            HStack { Text("Two items,"); Text("£2.70") }.accessibilityElement(children: .combine)
            UIKitView { SemanticGroupView(label: "Delivery options (UIKit)", titles: ["Standard", "Express"]) }
        }
        Section("42. banner / navigation / main / contentinfo") {
            Text("Landmarks have no equivalent; use headings.").accessibilityAddTraits(.isHeader)
        }
        Section("43. separator") {
            Text("Before the rule"); Divider(); Text("After the rule")
        }
        Section("44. presentation / none") {
            Image(systemName: "square.dashed").accessibilityHidden(true)
            Text("Text after a presentational image")
        }
    }
}
