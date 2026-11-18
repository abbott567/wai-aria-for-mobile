import SwiftUI

// The A11y probe for SwiftUI: a home list of the 44 entries of the mapping, and one screen per entry.
// Each screen implements the options the entry's page recommends for SwiftUI and nothing else, and
// nothing on it is built with UIKit; UIKit has an app of its own.
// Each entry's name matches its folder under maintaining/entries; the build checks that they do.
// An entry's number only sets its place in the list. It is never shown.
//
// Opening one entry directly, for the recorder: launch arguments  -entry aria-live

@main
struct A11yProbeSwiftUIApp: App {
    init() { ProbeDriver.startIfRequested() }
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
    @State private var path: [Int] = Home.entryFromLaunch.map { [$0] } ?? []

    /// The entry named on the command line, so the app can open straight onto it.
    static var entryFromLaunch: Int? {
        let args = CommandLine.arguments
        guard let i = args.firstIndex(of: "-entry"), i + 1 < args.count else { return nil }
        return (stateEntries + roleEntries).first { $0.name == args[i + 1] }?.id
    }

    var body: some View {
        NavigationStack(path: $path) {
            List {
                Section { ForEach(stateEntries) { e in NavigationLink(e.name, value: e.id) } } header: { Text("States and properties").textCase(nil) }
                Section { ForEach(roleEntries) { e in NavigationLink(e.name, value: e.id) } } header: { Text("Roles").textCase(nil) }
            }
            .navigationTitle("A11y probe SwiftUI")
            .navigationDestination(for: Int.self) { number in
                if let e = (stateEntries + roleEntries).first(where: { $0.id == number }) {
                    List { e.screen }.navigationTitle(e.name).navigationBarTitleDisplayMode(.inline)
                }
            }
        }
    }
}
