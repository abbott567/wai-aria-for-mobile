import SwiftUI
import UIKit

// The UIKit components that need a class of their own. Simple ones are built inline on the entry's screen.

/// UIKit: the .adjustable trait with increment and decrement (aria-valuenow).
final class AdjustableView: UIView {
    var level = 40
    override init(frame: CGRect) {
        super.init(frame: frame)
        isAccessibilityElement = true; accessibilityLabel = "Volume"; accessibilityTraits = .adjustable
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
    init(label: String, titles: [String]) {
        super.init(frame: .zero)
        axis = .horizontal; spacing = 12
        for (i, t) in titles.enumerated() {
            let b = uiButton(t) { b in self.arrangedSubviews.forEach { ($0 as? UIButton)?.accessibilityTraits.remove(.selected) }; b.accessibilityTraits.insert(.selected) }
            if i == 0 { b.accessibilityTraits.insert(.selected) }
            addArrangedSubview(b)
        }
        isAccessibilityElement = false; accessibilityTraits = .tabBar; accessibilityLabel = label
    }
    required init(coder: NSCoder) { fatalError() }
}

/// UIKit: custom content with high importance (aria-describedby).
final class CustomContentButton: UIButton, AXCustomContentProvider {
    var accessibilityCustomContent: [AXCustomContent]! = [{ let c = AXCustomContent(label: "Note", value: "Opens in a new window"); c.importance = .high; return c }()]
}

/// UIKit: a disabled custom element with the .notEnabled trait (aria-disabled).
final class NotEnabledLabel: UILabel {
    init(text: String) { super.init(frame: .zero); self.text = text; isAccessibilityElement = true; accessibilityTraits = [.button, .notEnabled] }
    required init?(coder: NSCoder) { fatalError() }
}

/// UIKit: a text field whose value carries the error (aria-invalid).
final class InvalidTextField: UITextField {
    init(label: String) { super.init(frame: .zero); borderStyle = .roundedRect; text = "craig@"; accessibilityLabel = label; accessibilityValue = "craig@, invalid, enter an email address in the correct format" }
    required init?(coder: NSCoder) { fatalError() }
}

// The three components below each own a UIButton and a UILabel that the entry's screen hosts as two separate
// views. Arranged together in a vertical UIStackView inside one hosted view, VoiceOver landed on the label but
// would not land on the button (iOS 27.0.1, 18 Nov 2026, by ear).

/// UIKit: a button and a label whose text changes, announced politely (aria-live).
final class LiveRegion: ObservableObject {
    private var count = 0
    let label = UILabel()
    private(set) lazy var button: UIButton = uiButton("Add item") { [weak self] _ in
        guard let self else { return }
        count += 1; label.text = "\(count) items in basket"
        postAnnouncementLater(label.text ?? "", polite: true)
    }
    init() { label.text = "0 items in basket" }
}

/// UIKit: a button that shows a message and announces it assertively (role=alert).
final class AlertMessage: ObservableObject {
    @Published var shown = false
    let label = UILabel()
    private(set) lazy var button: UIButton = uiButton("Break connection") { [weak self] _ in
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
        let b = uiButton("Info") { [weak self] _ in self?.shown.toggle() }
        b.accessibilityHint = "Prices include VAT"
        return b
    }()
    init() { label.text = "Prices include VAT" }
}
