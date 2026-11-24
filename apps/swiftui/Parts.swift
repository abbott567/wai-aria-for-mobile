import SwiftUI

// The one piece every screen shares. Nothing here is an example: what a screen tests is written out in full in its
// own file, in Attributes/.

/// The caption above an example. The text is the example's name on the attribute's page.
struct Caption: View {
    let name: String
    init(_ name: String) { self.name = name }
    var body: some View { Text(name).font(.footnote).foregroundStyle(.secondary) }
}
