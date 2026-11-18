import SwiftUI
import UIKit

// The A11y probe: a home list of the 44 entries of the mapping, and one screen per entry.
// Each screen has one headed group per framework, SwiftUI and UIKit, and each group implements
// the options the entry's page recommends for that framework and nothing else.
// Each entry's name matches its folder under maintaining/entries; the build checks that they do.
// An entry's number only sets its place in the list. It is never shown.

@main
struct A11yProbeApp: App {
    init() { Driver.startIfRequested() }
    var body: some Scene { WindowGroup { Home() } }
}

/// One entry of the mapping: its place in the order, its name, and the screen that implements it.
struct Entry: Identifiable {
    let id: Int          // the order only; people see the name
    let name: String
    let screen: AnyView
    init<V: View>(_ id: Int, _ name: String, @ViewBuilder _ screen: () -> V) { self.id = id; self.name = name; self.screen = AnyView(screen()) }
}

struct Home: View {
    @State private var path: [Int] = Driver.entryToOpen.map { [$0] } ?? []
    var body: some View {
        NavigationStack(path: $path) {
            List {
                Section { ForEach(stateEntries) { e in NavigationLink(e.name, value: e.id) } } header: { Text("States and properties").textCase(nil) }
                Section { ForEach(roleEntries) { e in NavigationLink(e.name, value: e.id) } } header: { Text("Roles").textCase(nil) }
            }
            .navigationTitle("A11y probe")
            .navigationDestination(for: Int.self) { number in
                if let e = (stateEntries + roleEntries).first(where: { $0.id == number }) {
                    List { e.screen }.navigationTitle(e.name).navigationBarTitleDisplayMode(.inline)
                }
            }
        }
    }
}
