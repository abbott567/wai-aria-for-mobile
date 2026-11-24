import SwiftUI

/// The aria-labelledby screen. Each example sits between its markers, which carry its caption.
struct AriaLabelledby: View {
    @State private var postcode = ""
    @State private var amount = ""
    @State private var paired = ""
    @State private var amountInside = ""

    // example: Don't: pair the label with the field
    @Namespace private var namespace
    // end example

    var body: some View {
        Caption("Named by one text element")

        // example: Named by one text element
        LabeledContent("Postcode") {
            TextField("", text: $postcode)
                .textFieldStyle(.roundedBorder) // hide
        }
        // end example

        Caption("Named by two text elements")

        // example: Named by two text elements
        HStack {
            Text("Amount")
            TextField("", text: $amount)
                .textFieldStyle(.roundedBorder) // hide
                .accessibilityLabel("Amount in pounds")
            Text("in pounds")
        }
        // end example

        // A mistake, shown on purpose so that it can be heard: the page says not to do this. On iOS 27 the paired
        // field was read with no name (heard by hand on 21 and 22 November 2026).
        Caption("Don't: pair the label with the field")

        // example: Don't: pair the label with the field
        HStack {
            Text("Postcode")
                .accessibilityLabeledPair(role: .label, id: "postcode", in: namespace)
            TextField("", text: $paired)
                .textFieldStyle(.roundedBorder) // hide
                .accessibilityLabeledPair(role: .content, id: "postcode", in: namespace)
        }
        // end example

        // A mistake, shown on purpose so that it can be heard: the page says not to do this. With the second text
        // beside it inside LabeledContent, the field was read with no name (heard by hand on 22 November 2026).
        Caption("Don't: put the second text inside LabeledContent")

        // example: Don't: put the second text inside LabeledContent
        LabeledContent {
            HStack {
                TextField("", text: $amountInside)
                    .textFieldStyle(.roundedBorder) // hide
                Text("in pounds")
            }
        } label: {
            Text("Amount")
        }
        // end example
    }
}
