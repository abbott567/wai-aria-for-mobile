import UIKit

// The Guidance screen: an entry's documentation, opened from the Guidance button at the top of its screen.
// It draws the blocks in guidance.json and decides none of the words; see shared/GuidanceData.swift.
// The recorder leaves the Guidance button out of every walk, as it does the Back button.

final class GuidanceViewController: UIViewController {
    private let entryName: String
    init(entry: String) { entryName = entry; super.init(nibName: nil, bundle: nil) }
    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Guidance"
        navigationItem.largeTitleDisplayMode = .never
        view.backgroundColor = .systemBackground
        let blocks = Guidance.blocks(for: entryName)
        let stack = UIStackView(arrangedSubviews: blocks.isEmpty ? [text("No guidance was found for this entry.")] : blocks.map(view(for:)))
        stack.axis = .vertical; stack.alignment = .fill; stack.spacing = 12
        let scroll = UIScrollView()
        scroll.alwaysBounceVertical = true
        scroll.translatesAutoresizingMaskIntoConstraints = false
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll); scroll.addSubview(stack)
        let guide = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            scroll.topAnchor.constraint(equalTo: guide.topAnchor), scroll.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scroll.leadingAnchor.constraint(equalTo: guide.leadingAnchor), scroll.trailingAnchor.constraint(equalTo: guide.trailingAnchor),
            stack.topAnchor.constraint(equalTo: scroll.contentLayoutGuide.topAnchor, constant: 16),
            stack.bottomAnchor.constraint(equalTo: scroll.contentLayoutGuide.bottomAnchor, constant: -48),
            stack.leadingAnchor.constraint(equalTo: scroll.contentLayoutGuide.leadingAnchor, constant: 20),
            stack.widthAnchor.constraint(equalTo: scroll.frameLayoutGuide.widthAnchor, constant: -40),
        ])
    }

    private var codeFont: UIFont { UIFontMetrics(forTextStyle: .callout).scaledFont(for: .monospacedSystemFont(ofSize: 15, weight: .regular)) }

    private func view(for block: GuidanceBlock) -> UIView {
        switch block.kind {
        case "heading":
            return heading(block.text ?? "")
        case "small":
            let l = text(block.text ?? "", style: .footnote); l.textColor = .secondaryLabel
            return l
        case "pre":
            let lines = (block.lines ?? []).map { line -> UILabel in
                let l = text(line); l.font = codeFont
                return l
            }
            let box = UIStackView(arrangedSubviews: lines)
            box.axis = .vertical; box.spacing = 6
            box.isLayoutMarginsRelativeArrangement = true
            box.layoutMargins = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
            box.backgroundColor = .secondarySystemBackground
            box.layer.cornerRadius = 6
            return box
        default:
            // One paragraph, with its code in a fixed-width face and its lead-in in bold.
            let body = UIFont.preferredFont(forTextStyle: .body)
            let bold = UIFont(descriptor: body.fontDescriptor.withSymbolicTraits(.traitBold) ?? body.fontDescriptor, size: 0)
            let whole = NSMutableAttributedString()
            for run in block.spans ?? [] {
                whole.append(NSAttributedString(string: run.text, attributes: [.font: run.style == "code" ? codeFont : run.style == "bold" ? bold : body]))
            }
            let l = text("")
            l.attributedText = whole
            return l
        }
    }
}
