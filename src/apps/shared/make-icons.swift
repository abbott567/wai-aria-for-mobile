// Draws the six probe apps' icons: a letter on a colour, so the apps can be told apart at a glance.
// Usage: swiftc -O shared/make-icons.swift -o /tmp/make-icons && /tmp/make-icons <folder to write into>
// It writes, for each app, <name>-1024.png (a full square, for the iPhone) and <name>-foreground.png
// (the letter alone on a clear background, for Android's adaptive icons). The colours are repeated in
// each Android app's ic_launcher_background colour.
import AppKit

let apps: [(name: String, letters: String, colour: (CGFloat, CGFloat, CGFloat))] = [
    ("swiftui", "S", (0.04, 0.35, 0.79)), ("uikit", "U", (0.35, 0.20, 0.72)),
    ("compose", "C", (0.07, 0.53, 0.26)), ("views", "V", (0.00, 0.47, 0.53)),
    ("rn", "RN", (0.15, 0.18, 0.24)), ("flutter", "F", (0.76, 0.33, 0.04)),
]

func png(size: Int, background: NSColor?, letters: String, fraction: CGFloat) -> Data {
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: size, pixelsHigh: size, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    let box = NSRect(x: 0, y: 0, width: size, height: size)
    (background ?? .clear).setFill(); box.fill()
    let font = NSFont.systemFont(ofSize: CGFloat(size) * fraction / (letters.count > 1 ? 1.45 : 1.0), weight: .bold)
    let text = NSAttributedString(string: letters, attributes: [.font: font, .foregroundColor: NSColor.white])
    let bounds = text.size()
    text.draw(at: NSPoint(x: (CGFloat(size) - bounds.width) / 2, y: (CGFloat(size) - bounds.height) / 2))
    NSGraphicsContext.restoreGraphicsState()
    return rep.representation(using: .png, properties: [:])!
}

let out = URL(fileURLWithPath: CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : ".")
for app in apps {
    let colour = NSColor(deviceRed: app.colour.0, green: app.colour.1, blue: app.colour.2, alpha: 1)
    try png(size: 1024, background: colour, letters: app.letters, fraction: 0.62).write(to: out.appendingPathComponent("\(app.name)-1024.png"))
    // Android crops an adaptive icon's foreground to its middle two thirds, so the letter is drawn smaller.
    try png(size: 432, background: nil, letters: app.letters, fraction: 0.40).write(to: out.appendingPathComponent("\(app.name)-foreground.png"))
    print(String(format: "%@ #%02X%02X%02X", app.name, Int(app.colour.0 * 255), Int(app.colour.1 * 255), Int(app.colour.2 * 255)))
}
