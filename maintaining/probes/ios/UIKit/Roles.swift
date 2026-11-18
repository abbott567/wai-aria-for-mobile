import UIKit

// Entries 22 to 44: roles, in UIKit only. Each entry builds the views for its screen.
// The comment on each is the option's name on the entry's page.

let roleEntries: [Entry] = [
    // Use UIButton or the button trait
    Entry(22, "button") { _ in
        [button("Save")]
    },
    // Use the link trait
    Entry(23, "link") { _ in
        let b = button("Delivery policy"); b.accessibilityTraits = .link
        return [b]
    },
    // Toggle button trait with a value
    Entry(24, "checkbox") { _ in
        let b = button("Send me updates") { b in b.accessibilityValue = b.accessibilityValue == "checked" ? "unchecked" : "checked" }
        b.accessibilityTraits = [.toggleButton]; b.accessibilityValue = "checked"
        return [b]
    },
    // Buttons with selection in a named group
    Entry(25, "radio") { _ in
        [SemanticGroupView(label: "Delivery speed", titles: ["Standard", "Express"], selected: 0)]
    },
    // Use UISwitch
    Entry(26, "switch") { _ in
        let s = UISwitch(); s.isOn = true; s.accessibilityLabel = "Notifications"
        let caption = text("Notifications"); caption.isAccessibilityElement = false     // the switch carries the name
        return [row(caption, s)]
    },
    Entry(27, "textbox") { _ in
        let search = UISearchBar(); search.placeholder = "Search"; search.searchBarStyle = .minimal
        search.widthAnchor.constraint(equalToConstant: 300).isActive = true
        return [variant("Use UITextField"), field(label: "Town", placeholder: "Town"), variant("Search field"), search]
    },
    // Button with the value in its label, and a hint
    Entry(28, "combobox") { _ in
        let b = button("Country: United Kingdom")
        b.menu = UIMenu(children: ["United Kingdom", "Ireland", "France"].map { name in
            UIAction(title: name, state: name == "United Kingdom" ? .on : .off) { _ in }
        })
        b.showsMenuAsPrimaryAction = true
        b.accessibilityHint = "Opens a list"
        return [b]
    },
    // Use UISlider or the adjustable trait
    Entry(29, "slider") { _ in
        let s = UISlider(); s.value = 0.6; s.accessibilityLabel = "Brightness"
        s.widthAnchor.constraint(equalToConstant: 240).isActive = true
        return [s]
    },
    // One adjustable element
    Entry(30, "spinbutton") { _ in
        [AdjustableView(label: "Quantity", value: 2, in: 1...10, step: 1, caption: { "Quantity: \($0)" }) { "\($0)" }]
    },
    // Use UIProgressView with a label that says progress
    Entry(31, "progressbar") { _ in
        let p = UIProgressView(progressViewStyle: .default); p.progress = 0.7; p.accessibilityLabel = "Upload progress"
        p.widthAnchor.constraint(equalToConstant: 240).isActive = true
        return [p]
    },
    // Add the header trait
    Entry(32, "heading") { _ in
        [heading("Your basket", style: .headline)]
    },
    // Image with a label
    Entry(33, "img") { _ in
        let picture = symbol("bicycle"); picture.isAccessibilityElement = true; picture.accessibilityLabel = "A red bicycle leaning on a wall"
        let dot = symbol("circle.fill"); dot.isAccessibilityElement = false
        return [picture, row(dot, text("Decorative dot before this text"), spacing: 6)]
    },
    // Use a table or collection view, and accept no announcement
    Entry(34, "list") { _ in
        [heading("3 items", style: .headline), SimpleTable(["Apples", "Pears", "Plums"])]
    },
    // Group the grid and put headers in the cells
    Entry(35, "table") { _ in
        func cell(_ string: String, bold: Bool = false, label: String? = nil) -> UILabel {
            let l = text(string, style: bold ? .headline : .body); l.accessibilityLabel = label
            l.widthAnchor.constraint(equalToConstant: 120).isActive = true
            return l
        }
        let grid = column(row(cell("Item", bold: true), cell("Price", bold: true)),
                          row(cell("Apples"), cell("£1.20", label: "Price, £1.20")),
                          row(cell("Pears"), cell("£1.50", label: "Price, £1.50")))
        grid.accessibilityContainerType = .semanticGroup; grid.accessibilityLabel = "Prices"
        return [grid]
    },
    // Tab bar trait on a container of selectable buttons
    Entry(36, "tablist") { _ in
        let panel = text("Two items, £2.70")
        let tabs = TabBarView(label: "Order", titles: ["Summary", "Items"])
        tabs.onSelect = { panel.text = $0 == 0 ? "Two items, £2.70" : "Apples, Pears" }
        return [tabs, panel]
    },
    // Use UIMenu
    Entry(37, "menu") { _ in
        let b = button("Edit")
        b.menu = UIMenu(children: ["Cut", "Copy", "Paste"].map { UIAction(title: $0) { _ in } }); b.showsMenuAsPrimaryAction = true
        b.accessibilityHint = "Opens a menu"
        return [b]
    },
    Entry(38, "dialog") { screen in
        let alert = button("Open alert dialog") { _ in
            let a = UIAlertController(title: "Discard changes?", message: "This cannot be undone.", preferredStyle: .alert)
            a.addAction(UIAlertAction(title: "Keep", style: .cancel)); a.addAction(UIAlertAction(title: "Discard", style: .destructive))
            screen.present(a, animated: true)
        }
        let custom = button("Open dialog") { b in _ = CustomDialog(title: "Edit name", over: screen.navigationController ?? screen, returnTo: b) }
        return [variant("Use UIAlertController for alerts"), alert, variant("Custom dialog"), custom]
    },
    // Post an announcement
    Entry(39, "alert") { _ in
        let message = text("Connection lost"); message.isHidden = true
        let b = button("Break connection") { _ in
            message.isHidden = false
            announceLater("Connection lost", polite: false)
        }
        return [b, message]
    },
    // Put the text in the hint
    Entry(40, "tooltip") { _ in
        let tip = text("Prices include VAT"); tip.isHidden = true
        let b = button("Info") { _ in tip.isHidden.toggle() }
        b.accessibilityHint = "Prices include VAT"
        return [b, tip]
    },
    Entry(41, "group") { _ in
        let merged = row(text("Two items,"), text("£2.70"), spacing: 4)
        merged.isAccessibilityElement = true; merged.accessibilityLabel = "Two items, £2.70"
        return [variant("Named group that keeps its children"), SemanticGroupView(label: "Delivery options", titles: ["Standard", "Express"]),
                variant("Merge into one element"), merged]
    },
    // Use headings instead
    Entry(42, "landmarks") { _ in
        [heading("Landmarks have no equivalent; use headings.", style: .headline)]
    },
    // Keep it out of the tree
    Entry(43, "separator") { _ in
        let rule = UIView(); rule.backgroundColor = .separator; rule.isAccessibilityElement = false
        rule.widthAnchor.constraint(equalToConstant: 260).isActive = true; rule.heightAnchor.constraint(equalToConstant: 1).isActive = true
        return [text("Before the rule"), rule, text("After the rule")]
    },
    // Hide the element
    Entry(44, "presentation") { _ in
        let picture = symbol("square.dashed"); picture.isAccessibilityElement = false
        return [picture, text("Text after a presentational image")]
    },
]
