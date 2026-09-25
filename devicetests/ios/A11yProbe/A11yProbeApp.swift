import SwiftUI

@main
struct A11yProbeApp: App {
    var body: some Scene { WindowGroup { ContentView() } }
}

struct ContentView: View {
    @State private var value1 = "1"
    @State private var plainText = ""
    @State private var combinedText = ""

    var body: some View {
        NavigationStack {
            List {
                Section("Test 1: button trait with a value") {
                    // Copies what Flutter's iOS bridge produces for a checked node:
                    // a button-trait element whose accessibilityValue is "1" or "0".
                    FlutterLikeRow(label: "Agree to terms", value: value1)
                        .onTapGesture { value1 = value1 == "1" ? "0" : "1" }
                    FlutterLikeRow(label: "Send me updates", value: "0")
                    FlutterLikeRow(label: "Plain button", value: nil)
                }
                Section("Test 2: combined children and editing") {
                    HStack {
                        Text("Plain name")
                        TextField("", text: $plainText)
                            .textFieldStyle(.roundedBorder)
                    }
                    HStack {
                        Text("Combined name")
                        TextField("", text: $combinedText)
                            .textFieldStyle(.roundedBorder)
                    }
                    .accessibilityElement(children: .combine)
                }
            }
            .navigationTitle("A11y probe")
        }
    }
}

struct FlutterLikeRow: View {
    let label: String
    let value: String?
    var body: some View {
        HStack {
            Text(label)
            Spacer()
            Text(value ?? "").foregroundStyle(.secondary)
        }
        .contentShape(Rectangle())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(label)
        .accessibilityAddTraits(.isButton)
        .modifier(OptionalValue(value: value))
    }
}

struct OptionalValue: ViewModifier {
    let value: String?
    func body(content: Content) -> some View {
        if let value { content.accessibilityValue(value) } else { content }
    }
}
