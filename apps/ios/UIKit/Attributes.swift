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
        let star = symbol("star.fill"); star.isAccessibilityElement = false
        let badge = row(symbol("star.fill"), text("New"), spacing: 4); badge.accessibilityElementsHidden = true
        return [variant("Hide one view"), row(star, text("Featured item"), spacing: 6), variant("Hide a subtree"), row(badge, text("Featured item"))]
    },
    Entry(6, "aria-checked") { _ in
        func check(_ traits: UIAccessibilityTraits) -> UIButton {
            let b = button("Agree to terms") { b in b.accessibilityValue = b.accessibilityValue == "checked" ? "unchecked" : "checked" }
            b.accessibilityTraits = traits; b.accessibilityValue = "checked"
            return b
        }
        return [variant("Toggle button trait with a value"), check([.toggleButton]), variant("Before iOS 17"), check([.button])]
    },
]
