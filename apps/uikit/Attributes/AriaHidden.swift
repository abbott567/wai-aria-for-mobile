import UIKit

/// The aria-hidden screen. Each example sits between its markers, which carry its caption, and beside the text
/// "Featured item". Every star but one is an element with a name, so it would be read if nothing hid it. An image view
/// is not an element until it is told to be one.
func ariaHidden() -> [UIView] {
    var views: [UIView] = []

    views.append(caption("Hidden image"))
    do {
        // example: Hidden image
        let star = UIImageView(image: UIImage(systemName: "star.fill"))
        star.isAccessibilityElement = true
        star.accessibilityLabel = "Star"
        star.accessibilityElementsHidden = true
        // end example

        views.append(row(star, text("Featured item"), spacing: 6))
    }

    views.append(caption("Hidden text"))
    do {
        // example: Hidden text
        let new = UILabel()
        new.text = "New"
        new.accessibilityElementsHidden = true
        // end example

        views.append(row(styled(new), text("Featured item"), spacing: 6))
    }

    views.append(caption("Hidden with everything inside it"))
    do {
        // example: Hidden with everything inside it
        let star = UIImageView(image: UIImage(systemName: "star.fill"))
        star.isAccessibilityElement = true
        star.accessibilityLabel = "Star"

        let new = UILabel()
        new.text = "New"

        let badge = UIStackView(arrangedSubviews: [star, new])
        badge.accessibilityElementsHidden = true
        // end example

        styled(new); badge.axis = .horizontal; badge.spacing = 4; badge.alignment = .center
        views.append(row(badge, text("Featured item")))
    }

    views.append(caption("Set to not hidden"))
    do {
        // example: Set to not hidden
        let star = UIImageView(image: UIImage(systemName: "star.fill"))
        star.isAccessibilityElement = true
        star.accessibilityLabel = "Star"
        star.accessibilityElementsHidden = false
        // end example

        views.append(row(star, text("Featured item"), spacing: 6))
    }

    views.append(caption("Not set"))
    do {
        // example: Not set
        let star = UIImageView(image: UIImage(systemName: "star.fill"))
        star.isAccessibilityElement = true
        star.accessibilityLabel = "Star"
        // end example

        views.append(row(star, text("Featured item"), spacing: 6))
    }

    // An image with no name and nothing set, like an image with no alt text on the web.
    views.append(caption("Not set, with no name"))
    do {
        // example: Not set, with no name
        let star = UIImageView(image: UIImage(systemName: "star.fill"))
        // end example

        views.append(row(star, text("Featured item"), spacing: 6))
    }

    // A mistake, shown on purpose so that it can be heard: ARIA in HTML says not to hide focusable elements.
    views.append(caption("Don't: hide a control"))
    do {
        // example: Don't: hide a control
        let save = UIButton(type: .system)
        save.setTitle("Save", for: .normal)
        save.accessibilityElementsHidden = true
        // end example

        views.append(row(styled(save), text("Featured item")))
    }

    return views
}
