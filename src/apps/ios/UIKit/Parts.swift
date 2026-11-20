import Accessibility
import UIKit

// The small pieces every screen uses, and the components that need a class of their own.

func button(_ title: String, _ action: ((UIButton) -> Void)? = nil) -> UIButton {
    let b = UIButton(type: .system)
    b.setTitle(title, for: .normal)
    b.titleLabel?.font = .preferredFont(forTextStyle: .body)
    if let action { b.addAction(UIAction { _ in action(b) }, for: .touchUpInside) }
    return b
}

func text(_ string: String, style: UIFont.TextStyle = .body) -> UILabel {
    let l = UILabel(); l.text = string; l.font = .preferredFont(forTextStyle: style); l.numberOfLines = 0
    return l
}

/// A heading: text with the header trait.
func heading(_ string: String, style: UIFont.TextStyle = .title3) -> UILabel {
    let l = text(string, style: style); l.accessibilityTraits = .header
    return l
}

/// Says which of the page's options the next component implements, where UIKit has more than one.
/// The text is the option's name on the entry page.
func variant(_ name: String) -> UILabel {
    let l = text(name, style: .footnote); l.textColor = .secondaryLabel
    return l
}

func row(_ views: UIView..., spacing: CGFloat = 12) -> UIStackView {
    let s = UIStackView(arrangedSubviews: views); s.axis = .horizontal; s.spacing = spacing; s.alignment = .center
    return s
}

func column(_ views: UIView..., spacing: CGFloat = 8) -> UIStackView {
    let s = UIStackView(arrangedSubviews: views); s.axis = .vertical; s.spacing = spacing; s.alignment = .leading
    return s
}

func field(label: String, text: String? = nil, width: CGFloat = 240) -> UITextField {
    let f = UITextField(); f.borderStyle = .roundedRect; f.text = text; f.accessibilityLabel = label
    f.widthAnchor.constraint(equalToConstant: width).isActive = true
    return f
}

/// A field's name, drawn above it for people who can see it. The field carries its name as its accessibilityLabel,
/// so this is hidden from VoiceOver. A placeholder with the same words was read out as well as the label.
func fieldName(_ string: String) -> UILabel {
    let l = text(string); l.isAccessibilityElement = false
    return l
}

func symbol(_ name: String) -> UIImageView { UIImageView(image: UIImage(systemName: name)) }

/// Post an announcement a moment after the tap. Posted synchronously inside the button's action, the announcement
/// reached VoiceOver's Caption Panel but was never spoken (iOS 26, 13 Oct 2026, by ear).
func announceLater(_ text: String, polite: Bool, after delay: TimeInterval = 1.0) {
    DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
        let s = NSAttributedString(string: text, attributes: polite ? [.accessibilitySpeechQueueAnnouncement: true] : [:])
        UIAccessibility.post(notification: .announcement, argument: s)
    }
}

/// One element with the .adjustable trait: a bar, or a line of text, whose value is swiped up and down.
final class AdjustableView: UIView {
    private var value: Int
    private let range: ClosedRange<Int>, step: Int, spoken: (Int) -> String
    private let visible: UILabel?

    /// `caption` gives it visible text such as "Quantity: 2"; without one it is drawn as a bar.
    init(label: String, value: Int, in range: ClosedRange<Int>, step: Int, caption: ((Int) -> String)? = nil, spoken: @escaping (Int) -> String) {
        self.value = value; self.range = range; self.step = step; self.spoken = spoken
        visible = caption.map { _ in UILabel() }
        super.init(frame: .zero)
        isAccessibilityElement = true; accessibilityLabel = label; accessibilityTraits = .adjustable
        if let visible, let caption {
            visible.font = .preferredFont(forTextStyle: .body); visible.translatesAutoresizingMaskIntoConstraints = false
            addSubview(visible)
            NSLayoutConstraint.activate([visible.topAnchor.constraint(equalTo: topAnchor), visible.bottomAnchor.constraint(equalTo: bottomAnchor),
                                         visible.leadingAnchor.constraint(equalTo: leadingAnchor), visible.trailingAnchor.constraint(equalTo: trailingAnchor)])
            show = { [weak visible] v in visible?.text = caption(v) }
        } else {
            backgroundColor = .systemFill; layer.cornerRadius = 6
            widthAnchor.constraint(equalToConstant: 220).isActive = true; heightAnchor.constraint(equalToConstant: 24).isActive = true
        }
        update()
    }
    required init?(coder: NSCoder) { fatalError() }
    private var show: (Int) -> Void = { _ in }
    private func update() { accessibilityValue = spoken(value); show(value) }
    override func accessibilityIncrement() { value = min(range.upperBound, value + step); update() }
    override func accessibilityDecrement() { value = max(range.lowerBound, value - step); update() }
}

/// A row of buttons, one of them carrying the .selected trait.
class SelectableRow: UIStackView {
    var onSelect: (Int) -> Void = { _ in }
    init(titles: [String], selected: Int?) {
        super.init(frame: .zero)
        axis = .horizontal; spacing = 16
        for (i, t) in titles.enumerated() {
            let b = button(t) { [weak self] b in
                self?.arrangedSubviews.forEach { ($0 as? UIButton)?.accessibilityTraits.remove(.selected) }
                b.accessibilityTraits.insert(.selected)
                self?.onSelect(i)
            }
            if i == selected { b.accessibilityTraits.insert(.selected) }
            addArrangedSubview(b)
        }
    }
    required init(coder: NSCoder) { fatalError() }
}

/// A container with the semantic-group type and a label, keeping its children (group, radio, selected).
final class SemanticGroupView: SelectableRow {
    init(label: String, titles: [String], selected: Int? = nil) {
        super.init(titles: titles, selected: selected)
        accessibilityContainerType = .semanticGroup; accessibilityLabel = label
    }
    required init(coder: NSCoder) { fatalError() }
}

/// A container with the .tabBar trait (tablist).
final class TabBarView: SelectableRow {
    init(label: String, titles: [String]) {
        super.init(titles: titles, selected: 0)
        isAccessibilityElement = false; accessibilityTraits = .tabBar; accessibilityLabel = label
    }
    required init(coder: NSCoder) { fatalError() }
}

/// Custom content with high importance (aria-describedby).
final class CustomContentButton: UIButton, AXCustomContentProvider {
    var accessibilityCustomContent: [AXCustomContent]! = [{ let c = AXCustomContent(label: "Note", value: "Opens in a new window"); c.importance = .high; return c }()]
}

/// A custom dialog: a card over a dimmed page, marked modal, with VoiceOver sent to its heading (dialog).
final class CustomDialog: UIView {
    init(title: String, over screen: UIViewController, returnTo opener: UIView) {
        super.init(frame: screen.view.bounds)
        autoresizingMask = [.flexibleWidth, .flexibleHeight]
        backgroundColor = UIColor.black.withAlphaComponent(0.4)
        let name = heading(title)
        let done = button("Done") { [weak self] _ in
            self?.removeFromSuperview()
            UIAccessibility.post(notification: .screenChanged, argument: opener)
        }
        let card = column(name, done, spacing: 16)
        card.isLayoutMarginsRelativeArrangement = true; card.layoutMargins = UIEdgeInsets(top: 20, left: 20, bottom: 20, right: 20)
        card.backgroundColor = .systemBackground; card.layer.cornerRadius = 12
        card.accessibilityViewIsModal = true
        card.translatesAutoresizingMaskIntoConstraints = false
        addSubview(card)
        NSLayoutConstraint.activate([card.centerXAnchor.constraint(equalTo: centerXAnchor), card.centerYAnchor.constraint(equalTo: centerYAnchor),
                                     card.widthAnchor.constraint(greaterThanOrEqualToConstant: 240)])
        screen.view.addSubview(self)
        UIAccessibility.post(notification: .screenChanged, argument: name)
    }
    required init?(coder: NSCoder) { fatalError() }
}

/// A plain table of rows, as tall as its rows, for the list entry.
final class SimpleTable: UITableView, UITableViewDataSource {
    private let items: [String]
    init(_ items: [String]) {
        self.items = items
        super.init(frame: .zero, style: .plain)
        dataSource = self; isScrollEnabled = false; rowHeight = 44
        register(UITableViewCell.self, forCellReuseIdentifier: "item")
        widthAnchor.constraint(equalToConstant: 280).isActive = true
        heightAnchor.constraint(equalToConstant: CGFloat(items.count) * 44).isActive = true
    }
    required init?(coder: NSCoder) { fatalError() }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { items.count }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "item", for: indexPath)
        var content = cell.defaultContentConfiguration(); content.text = items[indexPath.row]
        cell.contentConfiguration = content; cell.selectionStyle = .none
        return cell
    }
}
