import SwiftUI

/// The aria-hidden screen. Each example sits between its markers, which carry its caption, and beside the text
/// "Featured item". Every star but one has a name, so it would be read if nothing hid it.
struct AriaHidden: View {
    var body: some View {
        Caption("Hidden image")
        HStack {
            // example: Hidden image
            Image(systemName: "star.fill")
                .accessibilityLabel("Star")
                .accessibilityHidden(true)
            // end example

            Text("Featured item")
        }

        Caption("Hidden text")
        HStack {
            // example: Hidden text
            Text("New")
                .accessibilityHidden(true)
            // end example

            Text("Featured item")
        }

        Caption("Hidden with everything inside it")
        HStack {
            // example: Hidden with everything inside it
            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .accessibilityLabel("Star")
                Text("New")
            }
            .accessibilityHidden(true)
            // end example

            Text("Featured item")
        }

        Caption("Set to not hidden")
        HStack {
            // example: Set to not hidden
            Image(systemName: "star.fill")
                .accessibilityLabel("Star")
                .accessibilityHidden(false)
            // end example

            Text("Featured item")
        }

        Caption("Not set")
        HStack {
            // example: Not set
            Image(systemName: "star.fill")
                .accessibilityLabel("Star")
            // end example

            Text("Featured item")
        }

        // An image with no name and nothing set, like an image with no alt text on the web.
        Caption("Not set, with no name")
        HStack {
            // example: Not set, with no name
            Image(systemName: "star.fill")
            // end example

            Text("Featured item")
        }

        // A mistake, shown on purpose so that it can be heard: ARIA in HTML says not to hide focusable elements.
        Caption("Don't: hide a control")
        HStack {
            // example: Don't: hide a control
            Button("Save") { }
                .accessibilityHidden(true)
            // end example

            Text("Featured item")
        }
    }
}
