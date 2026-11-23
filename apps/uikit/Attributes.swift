import UIKit

// The attributes the guide covers so far, in UIKit only. Each entry builds the views for its screen.
// The comment on each is the option's name on the attribute's page.

let entries: [Entry] = [
    // Set the label
    Entry(1, "aria-label") { _ in
        let search = UIButton(type: .system); search.setImage(UIImage(systemName: "magnifyingglass"), for: .normal); search.accessibilityLabel = "Search"
        let close = button("X"); close.accessibilityLabel = "Close"
        return [variant("An icon with no text"), search, variant("Visible text replaced"), close]
    },
    // Write the label into the field
    Entry(2, "aria-labelledby") { _ in
        [variant("Named by one text element"), row(text("Postcode"), field(label: "Postcode")),
         variant("Named by two text elements"), row(text("Amount"), field(label: "Amount in pounds", width: 120), text("in pounds"))]
    },
    Entry(4, "aria-hidden") { _ in
        // Every star is an element with a name, so it would be read if nothing hid it. An image view is not an
        // element until it is told to be one.
        func star() -> UIImageView { let s = symbol("star.fill"); s.isAccessibilityElement = true; s.accessibilityLabel = "Star"; return s }
        func hidden<V: UIView>(_ v: V, _ value: Bool) -> V { v.accessibilityElementsHidden = value; return v }
        return [variant("Hidden image"), row(hidden(star(), true), text("Featured item"), spacing: 6),
                variant("Hidden text"), row(hidden(text("New"), true), text("Featured item"), spacing: 6),
                variant("Hidden with everything inside it"), row(hidden(row(star(), text("New"), spacing: 4), true), text("Featured item")),
                variant("Set to not hidden"), row(hidden(star(), false), text("Featured item"), spacing: 6),
                variant("Not set"), row(star(), text("Featured item"), spacing: 6),
                // An image with no name and nothing set, like an image with no alt text on the web.
                variant("Not set, with no name"), row(symbol("star.fill"), text("Featured item"), spacing: 6),
                // A mistake, shown on purpose so that it can be heard: ARIA in HTML says not to hide focusable elements.
                variant("Don't: hide a control"), row(hidden(button("Save"), true), text("Featured item"))]
    },
    Entry(6, "aria-checked") { _ in
        // nil is indeterminate.
        func box(_ b: UIButton, _ on: Bool?) { b.setImage(UIImage(systemName: on == nil ? "minus.square" : (on! ? "checkmark.square" : "square")), for: .normal) }
        func value(_ on: Bool?) -> String { on == nil ? "mixed" : (on! ? "checked" : "unchecked") }
        var agreed = true
        let agree = button("Agree to terms") { b in agreed.toggle(); b.accessibilityValue = value(agreed); box(b, agreed) }
        agree.accessibilityTraits = [.toggleButton]; agree.accessibilityValue = value(agreed); box(agree, agreed)
        // Indeterminate to start with. A press checks it, and after that it checks and unchecks.
        var selectAll: Bool? = nil
        let all = button("Select all") { b in selectAll = !(selectAll ?? false); b.accessibilityValue = value(selectAll); box(b, selectAll) }
        all.accessibilityTraits = [.toggleButton]; all.accessibilityValue = value(selectAll); box(all, selectAll)
        // A mistake, shown on purpose so that it can be heard: the checkmark is drawn, but no state is given.
        var remember = true
        let rememberMe = button("Remember me") { b in remember.toggle(); box(b, remember) }
        box(rememberMe, remember)
        return [variant("Checked or unchecked"), agree, variant("Indeterminate"), all,
                variant("Not set"), button("Read the terms"), variant("Don't: leave the state off"), rememberMe]
    },
    // Set the expanded status
    Entry(7, "aria-expanded") { _ in
        // The arrow points right when collapsed and down when expanded.
        func arrow(_ b: UIButton, _ open: Bool) { b.setImage(UIImage(systemName: open ? "chevron.down" : "chevron.right"), for: .normal) }
        // The expanded status is new in iOS 18. The app also runs on iOS 17, which has nothing for it.
        let delivery = text("Standard delivery takes 3 to 5 working days."); delivery.isHidden = true
        let deliveryButton = button("Delivery options") { b in
            delivery.isHidden.toggle(); arrow(b, !delivery.isHidden)
            if #available(iOS 18, *) { b.accessibilityExpandedStatus = delivery.isHidden ? .collapsed : .expanded }
        }
        arrow(deliveryButton, false)
        if #available(iOS 18, *) { deliveryButton.accessibilityExpandedStatus = .collapsed }
        // A mistake, shown on purpose so that it can be heard: the arrow turns and the text shows, but no state is given.
        let returns = text("You can return an item within 30 days."); returns.isHidden = true
        let returnsButton = button("Returns policy") { b in returns.isHidden.toggle(); arrow(b, !returns.isHidden) }
        arrow(returnsButton, false)
        return [variant("Collapsed or expanded"), deliveryButton, delivery,
                variant("Not set"), button("Contact us"),
                variant("Don't: leave the state off"), returnsButton, returns]
    },
]
