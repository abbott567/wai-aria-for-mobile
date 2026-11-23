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
        func check(_ traits: UIAccessibilityTraits) -> UIButton {
            let b = button("Agree to terms") { b in b.accessibilityValue = b.accessibilityValue == "checked" ? "unchecked" : "checked" }
            b.accessibilityTraits = traits; b.accessibilityValue = "checked"
            return b
        }
        return [variant("Toggle button trait with a value"), check([.toggleButton]), variant("Before iOS 17"), check([.button])]
    },
]
