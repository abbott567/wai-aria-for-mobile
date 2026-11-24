import UIKit

/// The aria-checked screen. Each example sits between its markers, which carry its caption.
func ariaChecked() -> [UIView] {
    var views: [UIView] = []

    views.append(caption("Checked or unchecked"))
    do {
        // example: Checked or unchecked
        var agreed = true

        let agree = UIButton(type: .system)
        agree.setTitle("Agree to terms", for: .normal)
        agree.setImage(UIImage(systemName: "checkmark.square"), for: .normal)
        agree.accessibilityTraits = [.toggleButton]
        agree.accessibilityValue = "checked"
        agree.addAction(UIAction { _ in
            agreed.toggle()
            agree.accessibilityValue = agreed ? "checked" : "unchecked"
            agree.setImage(UIImage(systemName: agreed ? "checkmark.square" : "square"), for: .normal)
        }, for: .touchUpInside)
        // end example

        views.append(styled(agree))
    }

    // Indeterminate to start with. A press checks it, and after that it checks and unchecks.
    views.append(caption("Indeterminate"))
    do {
        // example: Indeterminate
        var checked: Bool? = nil   // nil is indeterminate

        let selectAll = UIButton(type: .system)
        selectAll.setTitle("Select all", for: .normal)
        selectAll.setImage(UIImage(systemName: "minus.square"), for: .normal)
        selectAll.accessibilityTraits = [.toggleButton]
        selectAll.accessibilityValue = "mixed"
        selectAll.addAction(UIAction { _ in
            checked = !(checked ?? false)
            selectAll.accessibilityValue = checked == true ? "checked" : "unchecked"
            selectAll.setImage(UIImage(systemName: checked == true ? "checkmark.square" : "square"), for: .normal)
        }, for: .touchUpInside)
        // end example

        views.append(styled(selectAll))
    }

    views.append(caption("Not set"))
    do {
        // example: Not set
        let read = UIButton(type: .system)
        read.setTitle("Read the terms", for: .normal)
        // end example

        views.append(styled(read))
    }

    // A mistake, shown on purpose so that it can be heard: the checkmark is drawn, but no state is given.
    views.append(caption("Don't: leave the state off"))
    do {
        // example: Don't: leave the state off
        var remember = true

        let rememberMe = UIButton(type: .system)
        rememberMe.setTitle("Remember me", for: .normal)
        rememberMe.setImage(UIImage(systemName: "checkmark.square"), for: .normal)
        rememberMe.addAction(UIAction { _ in
            remember.toggle()
            rememberMe.setImage(UIImage(systemName: remember ? "checkmark.square" : "square"), for: .normal)
        }, for: .touchUpInside)
        // end example

        views.append(styled(rememberMe))
    }

    return views
}
