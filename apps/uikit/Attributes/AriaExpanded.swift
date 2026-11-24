import UIKit

/// The arrow on a button: right when collapsed and down when expanded.
private func arrow(_ button: UIButton, _ open: Bool) {
    button.setImage(UIImage(systemName: open ? "chevron.down" : "chevron.right"), for: .normal)
}

/// The aria-expanded screen. Each example sits between its markers, which carry its caption.
func ariaExpanded() -> [UIView] {
    var views: [UIView] = []

    // The expanded status is new in iOS 18. The app also runs on iOS 17, which has nothing for it.
    views.append(caption("Collapsed or expanded"))
    do {
        // example: Collapsed or expanded
        let details = UILabel()
        details.text = "Standard delivery takes 3 to 5 working days."
        details.isHidden = true

        let delivery = UIButton(type: .system)
        delivery.setTitle("Delivery options", for: .normal)
        if #available(iOS 18, *) { delivery.accessibilityExpandedStatus = .collapsed }
        delivery.addAction(UIAction { _ in
            details.isHidden.toggle()
            arrow(delivery, !details.isHidden) // hide
            if #available(iOS 18, *) { delivery.accessibilityExpandedStatus = details.isHidden ? .collapsed : .expanded }
        }, for: .touchUpInside)
        // end example

        arrow(delivery, false)
        views += [styled(delivery), styled(details)]
    }

    views.append(caption("Not set"))
    do {
        // example: Not set
        let contact = UIButton(type: .system)
        contact.setTitle("Contact us", for: .normal)
        // end example

        views.append(styled(contact))
    }

    // A mistake, shown on purpose so that it can be heard: the arrow turns and the text shows, but no state is given.
    views.append(caption("Don't: leave the state off"))
    do {
        // example: Don't: leave the state off
        let policy = UILabel()
        policy.text = "You can return an item within 30 days."
        policy.isHidden = true

        let returns = UIButton(type: .system)
        returns.setTitle("Returns policy", for: .normal)
        returns.addAction(UIAction { _ in
            policy.isHidden.toggle()
            arrow(returns, !policy.isHidden) // hide
        }, for: .touchUpInside)
        // end example

        arrow(returns, false)
        views += [styled(returns), styled(policy)]
    }

    return views
}
