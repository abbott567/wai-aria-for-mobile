import SwiftUI

// The SwiftUI test app: a home list of the attributes the guide covers, and one screen for each.
// Nothing in it is built with UIKit; UIKit has an app of its own.
// The attributes are listed in Entries.swift, and each has a file of its own in Attributes/.
//
// To open one screen directly, launch with the arguments  -entry aria-label

@main
struct A11yProbeSwiftUIApp: App {
    var body: some Scene { WindowGroup { Home() } }
}

/// One attribute: its name, and the screen that shows it.
struct Entry: Identifiable {
    let name: String
    let screen: AnyView
    var id: String { name }
    init<V: View>(_ name: String, @ViewBuilder _ screen: () -> V) { self.name = name; self.screen = AnyView(screen()) }
}

struct Home: View {
    @State private var path: [String] = Home.entryFromLaunch.map { [$0] } ?? []

    /// The entry named on the command line, so the app can open straight onto it. An unknown name gives the home list.
    static var entryFromLaunch: String? {
        let args = CommandLine.arguments
        guard let i = args.firstIndex(of: "-entry"), i + 1 < args.count else { return nil }
        return entries.first { $0.name == args[i + 1] }?.name
    }

    var body: some View {
        NavigationStack(path: $path) {
            List { ForEach(entries) { e in NavigationLink(e.name, value: e.name) } }
                .navigationTitle("ARIA SwiftUI")
                .navigationDestination(for: String.self) { name in
                    if let e = entries.first(where: { $0.name == name }) { EntryScreen(entry: e) }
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
