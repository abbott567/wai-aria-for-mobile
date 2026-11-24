import UIKit

// The small pieces every screen uses for its captions, layout and styling. Nothing here is an example: what a screen
// tests is written out in full in its own file, in Attributes/.

/// The caption above an example. The text is the example's name on the attribute's page.
func caption(_ name: String) -> UILabel {
    let l = text(name, style: .footnote); l.textColor = .secondaryLabel
    return l
}

/// Ordinary text beside an example, such as "Featured item".
func text(_ string: String, style: UIFont.TextStyle = .body) -> UILabel {
    let l = UILabel(); l.text = string; l.font = .preferredFont(forTextStyle: style); l.numberOfLines = 0
    return l
}

/// The app's font, for a button or a label that an example has built. A label is also left free to wrap.
@discardableResult
func styled<V: UIView>(_ view: V) -> V {
    if let button = view as? UIButton { button.titleLabel?.font = .preferredFont(forTextStyle: .body) }
    if let label = view as? UILabel { label.font = .preferredFont(forTextStyle: .body); label.numberOfLines = 0 }
    return view
}

func row(_ views: UIView..., spacing: CGFloat = 12) -> UIStackView {
    let s = UIStackView(arrangedSubviews: views); s.axis = .horizontal; s.spacing = spacing; s.alignment = .center
    return s
}
