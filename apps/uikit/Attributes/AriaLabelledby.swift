import UIKit

/// The aria-labelledby screen. Each example sits between its markers, which carry its caption.
func ariaLabelledby() -> [UIView] {
    var views: [UIView] = []

    views.append(caption("Named by one text element"))
    do {
        // example: Named by one text element
        let label = UILabel()
        label.text = "Postcode"

        let field = UITextField()
        field.borderStyle = .roundedRect
        field.accessibilityLabel = "Postcode"
        // end example

        field.widthAnchor.constraint(equalToConstant: 240).isActive = true
        views.append(row(styled(label), field))
    }

    views.append(caption("Named by two text elements"))
    do {
        // example: Named by two text elements
        let before = UILabel()
        before.text = "Amount"

        let amount = UITextField()
        amount.borderStyle = .roundedRect
        amount.accessibilityLabel = "Amount in pounds"

        let after = UILabel()
        after.text = "in pounds"
        // end example

        amount.widthAnchor.constraint(equalToConstant: 120).isActive = true
        views.append(row(styled(before), amount, styled(after)))
    }

    return views
}
