import SwiftUI

/// The aria-label screen. Each example sits between its markers, which carry its caption.
struct AriaLabel: View {
    var body: some View {
        Caption("An icon with no text")

        // example: An icon with no text
        Button { } label: { Image(systemName: "magnifyingglass") }
            .accessibilityLabel("Search")
        // end example

        Caption("Visible text replaced")

        // example: Visible text replaced
        Button("X") { }
            .accessibilityLabel("Close")
        // end example
    }
}
