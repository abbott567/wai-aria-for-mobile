import Foundation

// What a Guidance screen shows, read from the guidance.json in the app's bundle. The SwiftUI and UIKit apps both
// compile this file; each draws the blocks its own way.
//
// guidance.json is written by maintaining/build.py from an entry's data and recordings. The words, the section
// names and their order are all decided there. To change what a Guidance screen says, change the entry's
// entry.yaml or build.py, rebuild, then rebuild the app.

/// One thing to draw: a heading, a paragraph of runs, the lines of a recording, or small print.
struct GuidanceBlock: Decodable {
    /// A stretch of a paragraph. `style` is "code", "bold" or empty.
    struct Run: Decodable {
        let text: String
        let style: String
    }
    let kind: String            // "heading", "text", "pre" or "small"
    var text: String?
    var spans: [Run]?
    var lines: [String]?
    var os: String?             // set on a block that belongs to one phone only
}

enum Guidance {
    private struct File: Decodable { let entries: [String: [GuidanceBlock]] }

    /// The blocks for one entry, by its name, without any that belong to an Android phone.
    static func blocks(for entry: String) -> [GuidanceBlock] {
        guard let url = Bundle.main.url(forResource: "guidance", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let file = try? JSONDecoder().decode(File.self, from: data) else { return [] }
        return (file.entries[entry] ?? []).filter { $0.os == nil || $0.os == "ios" }
    }
}
