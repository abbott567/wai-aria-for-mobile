import SwiftUI

/// The aria-expanded screen. Each example sits between its markers, which carry its caption. An example with state
/// has two marked parts: its state here at the top, and its control further down.
struct AriaExpanded: View {
    // example: Collapsed or expanded
    @State private var delivery = false
    // end example

    // example: Don't: leave the state off
    @State private var returns = false
    // end example

    var body: some View {
        // SwiftUI has no setting for an expanded state. DisclosureGroup is its own control for showing and hiding content.
        Caption("Collapsed or expanded")

        // example: Collapsed or expanded
        DisclosureGroup("Delivery options", isExpanded: $delivery) {
            Text("Standard delivery takes 3 to 5 working days.")
        }
        // end example

        Caption("Not set")

        // example: Not set
        Button("Contact us") { }
        // end example

        // A mistake, shown on purpose so that it can be heard: the arrow turns and the text shows, but no state is given.
        Caption("Don't: leave the state off")

        // example: Don't: leave the state off
        Button { returns.toggle() } label: {
            Label("Returns policy", systemImage: returns ? "chevron.down" : "chevron.right")
        }
        if returns { Text("You can return an item within 30 days.") }
        // end example
    }
}
