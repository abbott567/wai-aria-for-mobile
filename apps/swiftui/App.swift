import SwiftUI

// The SwiftUI test app: a home list of the attributes the guide covers, and one screen for each.
// Nothing in it is built with UIKit; UIKit has an app of its own.
// An entry's number only sets its place in the list. It is never shown.
//
// To open one screen directly, launch with the arguments  -entry aria-label

@main
struct A11yProbeSwiftUIApp: App {
    var body: some Scene { WindowGroup { Home() } }
}

/// One attribute: its place in the order, its name, and the screen that shows it.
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
        return entries.first { $0.name == args[i + 1] }?.id
    }

    var body: some View {
        NavigationStack(path: $path) {
            List { ForEach(entries) { e in NavigationLink(e.name, value: e.id) } }
                .navigationTitle("ARIA SwiftUI")
                .navigationDestination(for: Int.self) { number in
                    if let e = entries.first(where: { $0.id == number }) { EntryScreen(entry: e) }
                }
        }
    }
}

/// One attribute's own screen: its name as the title, then its examples.
struct EntryScreen: View {
    let entry: Entry

    var body: some View {
        List { entry.screen }
            .navigationTitle(entry.name)
            .navigationBarTitleDisplayMode(.inline)
    }
}
