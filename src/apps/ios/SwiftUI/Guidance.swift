import SwiftUI

// The Guidance screen: an entry's documentation, opened from the Guidance button at the top of its screen.
// It draws the blocks in guidance.json and decides none of the words; see shared/GuidanceData.swift.
// The recorder leaves the Guidance button out of every walk, as it does the Back button.

/// An entry's own screen, with the Guidance button in the bar above it.
struct EntryScreen: View {
    let entry: Entry
    /// Starts open when the app is launched with -guidance after -entry, so the screen can be checked without a tap.
    @State private var showingGuidance = CommandLine.arguments.contains("-guidance")

    var body: some View {
        List { entry.screen }
            .navigationTitle(entry.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Guidance") { showingGuidance = true } } }
            .navigationDestination(isPresented: $showingGuidance) { GuidanceScreen(entry: entry.name) }
    }
}

struct GuidanceScreen: View {
    let entry: String

    var body: some View {
        let blocks = Guidance.blocks(for: entry)
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                if blocks.isEmpty { Text("No guidance was found for this entry.") }
                ForEach(Array(blocks.enumerated()), id: \.offset) { _, block in
                    switch block.kind {
                    case "heading":
                        Text(block.text ?? "").font(.title3.bold()).padding(.top, 8).accessibilityAddTraits(.isHeader)
                    case "small":
                        Text(block.text ?? "").font(.footnote).foregroundStyle(.secondary)
                    case "pre":
                        VStack(alignment: .leading, spacing: 6) {
                            ForEach(Array((block.lines ?? []).enumerated()), id: \.offset) { _, line in
                                Text(line).font(.callout.monospaced())
                            }
                        }
                        .padding(10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 6))
                    default:
                        paragraph(block.spans ?? [])
                    }
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .navigationTitle("Guidance")
        .navigationBarTitleDisplayMode(.inline)
    }

    /// One paragraph, with its code in a fixed-width face and its lead-in in bold.
    private func paragraph(_ runs: [GuidanceBlock.Run]) -> Text {
        runs.reduce(Text("")) { whole, run in
            whole + (run.style == "code" ? Text(run.text).font(.callout.monospaced()) : run.style == "bold" ? Text(run.text).bold() : Text(run.text))
        }
    }
}
