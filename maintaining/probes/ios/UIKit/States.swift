import UIKit

// Entries 1 to 21: states and properties, in UIKit only. Each entry builds the views for its screen.
// The comment on each is the option's name on the entry's page.

let stateEntries: [Entry] = [
    // Set the label
    Entry(1, "aria-label") { _ in
        let b = UIButton(type: .system); b.setImage(UIImage(systemName: "magnifyingglass"), for: .normal); b.accessibilityLabel = "Search"
        return [b]
    },
    // Write the label into the field
    Entry(2, "aria-labelledby") { _ in
        [row(text("Postcode"), field(label: "Postcode"))]
    },
    Entry(3, "aria-describedby") { _ in
        let hinted = button("Open report"); hinted.accessibilityHint = "Opens in a new window"
        let custom = CustomContentButton(type: .system); custom.setTitle("Open report", for: .normal); custom.titleLabel?.font = .preferredFont(forTextStyle: .body)
        return [variant("Hint for action help"), hinted, variant("Custom content for text that must be heard"), custom]
    },
    Entry(4, "aria-hidden") { _ in
        let star = symbol("star.fill"); star.isAccessibilityElement = false
        let badge = row(symbol("star.fill"), text("New"), spacing: 4); badge.accessibilityElementsHidden = true
        return [variant("Hide one view"), row(star, text("Featured item"), spacing: 6), variant("Hide a subtree"), row(badge, text("Featured item"))]
    },
    // Expose the state as the value
    Entry(5, "aria-expanded") { _ in
        let panel = text("Delivery takes 3 to 5 days."); panel.isHidden = true
        let b = button("Show details") { b in
            let open = b.accessibilityValue != "Expanded"
            b.accessibilityValue = open ? "Expanded" : "Collapsed"; panel.isHidden = !open
        }
        b.accessibilityValue = "Collapsed"
        return [b, panel]
    },
    Entry(6, "aria-checked") { _ in
        func check(_ traits: UIAccessibilityTraits) -> UIButton {
            let b = button("Agree to terms") { b in b.accessibilityValue = b.accessibilityValue == "checked" ? "unchecked" : "checked" }
            b.accessibilityTraits = traits; b.accessibilityValue = "checked"
            return b
        }
        return [variant("Toggle button trait with a value"), check([.toggleButton]), variant("Before iOS 17"), check([.button])]
    },
    // Add the selected trait
    Entry(7, "aria-selected") { _ in
        [SemanticGroupView(label: "Folders", titles: ["Inbox", "Sent"], selected: 0)]
    },
    // Toggle button trait with On and Off
    Entry(8, "aria-pressed") { _ in
        let b = button("Bold") { b in b.accessibilityValue = b.accessibilityValue == "On" ? "Off" : "On" }
        b.accessibilityTraits = [.toggleButton]; b.accessibilityValue = "On"
        return [b]
    },
    Entry(9, "aria-disabled") { _ in
        let control = button("Submit"); control.isEnabled = false; control.accessibilityTraits.insert(.notEnabled)
        let custom = text("Submit"); custom.textColor = .tertiaryLabel; custom.isAccessibilityElement = true; custom.accessibilityTraits = [.button, .notEnabled]
        return [variant("Disable the control"), control, variant("Custom element"), custom]
    },
    // Mark it selected
    Entry(10, "aria-current") { _ in
        let links = ["Home", "Orders", "Account"].enumerated().map { i, name -> UIButton in
            let b = button(name); b.accessibilityTraits = i == 0 ? [.link, .selected] : [.link]
            return b
        }
        let bar = UIStackView(arrangedSubviews: links); bar.axis = .horizontal; bar.spacing = 16
        return [bar]
    },
    // Say it in the text, announce when done
    Entry(11, "aria-busy") { _ in
        let status = text("Not started")
        let b = button("Load results") { _ in
            status.text = "Loading results"
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                status.text = "3 results loaded"
                UIAccessibility.post(notification: .announcement, argument: "Results loaded")
            }
        }
        return [b, status]
    },
    // Put the error in the value and announce it
    Entry(12, "aria-invalid") { _ in
        let message = "Enter an email address in the correct format"
        let email = field(label: "Email", text: "craig@")
        let error = text(message, style: .footnote); error.textColor = .systemRed; error.isHidden = true
        let validate = button("Validate") { _ in
            let entered = email.text ?? ""
            let invalid = !entered.contains("@") || entered.hasSuffix("@")
            email.accessibilityValue = invalid ? "\(entered), invalid, enter an email address in the correct format" : nil
            error.isHidden = !invalid
            if invalid { announceLater(message, polite: false) }
        }
        return [email, error, validate]
    },
    // Announce the change
    Entry(13, "aria-live") { _ in
        var count = 0
        let basket = text("0 items in basket")
        let add = button("Add item") { _ in
            count += 1; basket.text = "\(count) items in basket"
            announceLater(basket.text ?? "", polite: true)
        }
        return [add, basket]
    },
    // Mark the overlay modal and move focus (a system alert does both)
    Entry(14, "aria-modal") { screen in
        [button("Delete item") { _ in
            let alert = UIAlertController(title: "Delete this item?", message: "This cannot be undone.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel)); alert.addAction(UIAlertAction(title: "Delete", style: .destructive))
            screen.present(alert, animated: true)
        }]
    },
    // Adjustable trait with increment and decrement
    Entry(15, "aria-valuenow") { _ in
        [AdjustableView(label: "Volume", value: 40, in: 0...100, step: 10) { "\($0) percent" }]
    },
    Entry(16, "aria-haspopup") { screen in
        let system = button("Options")
        system.menu = UIMenu(children: [UIAction(title: "Rename") { _ in }, UIAction(title: "Delete") { _ in }]); system.showsMenuAsPrimaryAction = true
        system.accessibilityHint = "Opens a menu"
        let custom = button("Options") { b in
            let sheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
            ["Rename", "Delete"].forEach { sheet.addAction(UIAlertAction(title: $0, style: .default)) }
            sheet.addAction(UIAlertAction(title: "Cancel", style: .cancel))
            sheet.popoverPresentationController?.sourceView = b
            screen.present(sheet, animated: true)
        }
        custom.accessibilityHint = "Opens a menu"
        return [variant("Use a system menu"), system, variant("Say it in the hint"), custom]
    },
    // Add the header trait
    Entry(17, "aria-level") { _ in
        [heading("Delivery")]
    },
    // Put the position in the label
    Entry(18, "aria-posinset") { _ in
        ["Apples", "Pears", "Plums"].enumerated().map { i, item in
            let l = text(item); l.accessibilityLabel = "\(item), \(i + 1) of 3"
            return l
        }
    },
    // Put required in the label
    Entry(19, "aria-required") { _ in
        [field(label: "Name, required", placeholder: "Name (required)")]
    },
    // Put the word in the label
    Entry(20, "aria-roledescription") { _ in
        let l = text("Welcome to the tour"); l.accessibilityLabel = "Welcome to the tour, slide"
        return [l]
    },
    // Order the elements, and move focus if needed
    Entry(21, "aria-controls") { _ in
        let panel = text("Filter panel content"); panel.isHidden = true
        let group = column()
        let toggle = button("Toggle filters") { b in
            panel.isHidden.toggle()
            group.accessibilityElements = panel.isHidden ? [b] : [b, panel]
            if !panel.isHidden { UIAccessibility.post(notification: .layoutChanged, argument: panel) }
        }
        group.addArrangedSubview(toggle); group.addArrangedSubview(panel)
        group.accessibilityElements = [toggle]
        return [group]
    },
]
