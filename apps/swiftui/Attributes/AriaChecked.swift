import SwiftUI

/// The aria-checked screen. Each example sits between its markers, which carry its caption. An example with state has
/// two marked parts: its state here at the top, and its control further down.
struct AriaChecked: View {
    // example: Checked or unchecked
    @State private var agreed = true
    // end example

    // example: Indeterminate
    @State private var selectAll: Bool? = nil   // nil is indeterminate
    // end example

    // example: Don't: leave the state off
    @State private var remember = true
    // end example

    var body: some View {
        Caption("Checked or unchecked")

        // example: Checked or unchecked
        Button { agreed.toggle() } label: {
            Label("Agree to terms", systemImage: agreed ? "checkmark.square" : "square")
        }
        .accessibilityAddTraits(.isToggle)
        .accessibilityValue(agreed ? "checked" : "unchecked")
        // end example

        // Indeterminate to start with. A press checks it, and after that it checks and unchecks.
        Caption("Indeterminate")

        // example: Indeterminate
        Button { selectAll = !(selectAll ?? false) } label: {
            Label("Select all", systemImage: selectAll == nil ? "minus.square" : (selectAll! ? "checkmark.square" : "square"))
        }
        .accessibilityAddTraits(.isToggle)
        .accessibilityValue(selectAll == nil ? "mixed" : (selectAll! ? "checked" : "unchecked"))
        // end example

        Caption("Not set")

        // example: Not set
        Button("Read the terms") { }
        // end example

        // A mistake, shown on purpose so that it can be heard: the checkmark is drawn, but no state is given.
        Caption("Don't: leave the state off")

        // example: Don't: leave the state off
        Button { remember.toggle() } label: {
            Label("Remember me", systemImage: remember ? "checkmark.square" : "square")
        }
        // end example
    }
}
