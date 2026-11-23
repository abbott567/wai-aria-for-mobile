import SwiftUI

/// The caption above an example, where a screen has more than one. The text is the option's name on the attribute's page.
struct Variant: View {
    let name: String
    init(_ name: String) { self.name = name }
    var body: some View { Text(name).font(.footnote).foregroundStyle(.secondary) }
}
