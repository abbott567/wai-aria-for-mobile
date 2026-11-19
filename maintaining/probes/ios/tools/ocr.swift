// Prints the text recognised in an image using macOS Vision. Usage: ocr <image> [band]
// With "band", only VoiceOver's Caption Panel is read: the dark strip at the bottom of the screen,
// found by scanning rows upward from the bottom while they stay dark.
import Foundation
import Vision
import AppKit
let args = CommandLine.arguments
guard args.count > 1, let img = NSImage(contentsOfFile: args[1]), var cg = img.cgImage(forProposedRect: nil, context: nil, hints: nil) else { print("no image"); exit(1) }
if args.count > 2 && args[2] == "band" {
    let w = cg.width, h = cg.height
    let ctx = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4, space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    ctx.draw(cg, in: CGRect(x: 0, y: 0, width: w, height: h))
    let px = ctx.data!.bindMemory(to: UInt8.self, capacity: w * h * 4)
    func rowDark(_ y: Int) -> Bool {   // y from the top of the image; bitmap memory is top-down
        var dark = 0; var n = 0
        for x in stride(from: w / 10, to: w * 9 / 10, by: 6) { let i = (y * w + x) * 4; if Int(px[i]) + Int(px[i+1]) + Int(px[i+2]) < 330 { dark += 1 }; n += 1 }
        return dark * 100 / max(n, 1) >= 55   // mostly dark, even through a line of white text
    }
    var top = h - 1
    // Climb from the bottom through the dark panel; a line of white text is a short light run, the page above is a long one.
    var y = h - 1; var dark = 0; var light = 0
    while y > h / 2 {
        if rowDark(y) { dark += 1; light = 0; top = y } else { light += 1; if light > 45 { break } }
        y -= 1
    }
    if dark > 20 { cg = cg.cropping(to: CGRect(x: 0, y: top, width: w, height: h - top)) ?? cg; FileHandle.standardError.write("band rows \(top)-\(h)\n".data(using: .utf8)!) } else { print(""); exit(0) }
}
/// The text in an image: lines top to bottom, and the pieces of a line left to right. The Caption Panel highlights the
/// word being spoken, and Vision can return that word as a piece of its own, slightly higher or lower than the rest
/// of its line.
func read(_ image: CGImage) -> [String] {
    let req = VNRecognizeTextRequest()
    req.recognitionLevel = .accurate
    req.usesLanguageCorrection = false
    try? VNImageRequestHandler(cgImage: image, options: [:]).perform([req])
    var lines: [[VNRecognizedTextObservation]] = []
    for o in (req.results ?? []).sorted(by: { $0.boundingBox.midY > $1.boundingBox.midY }) {
        if let i = lines.firstIndex(where: { abs($0[0].boundingBox.midY - o.boundingBox.midY) < min($0[0].boundingBox.height, o.boundingBox.height) * 0.6 }) { lines[i].append(o) } else { lines.append([o]) }
    }
    return lines.map { line in line.sorted { $0.boundingBox.minX < $1.boundingBox.minX }.compactMap { $0.topCandidates(1).first?.string }.joined(separator: " ") }
}

/// The image at twice the size. Vision misses a short word alone in the panel, such as "Item", at the phone's own size.
func doubled(_ image: CGImage) -> CGImage {
    let w = image.width * 2, h = image.height * 2
    guard let ctx = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4, space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return image }
    ctx.interpolationQuality = .high
    ctx.draw(image, in: CGRect(x: 0, y: 0, width: w, height: h))
    return ctx.makeImage() ?? image
}

/// A word said twice running with nothing between, which is how the highlighted word comes back when Vision returns
/// it both on its own and within its line: "Toggle filters, Button Button".
func withoutEchoes(_ s: String) -> String {
    s.replacingOccurrences(of: #"\b(\w+) \1\b"#, with: "$1", options: .regularExpression)
}

var lines = read(cg)
let said = lines.joined(separator: " ")
// The phone's own size reads best, so the doubled image is a second opinion only: when nothing was read at all, and
// when a word came back twice running and the doubled image reads the same line with the word once.
if said.trimmingCharacters(in: .whitespaces).isEmpty {
    lines = read(doubled(cg))
} else if withoutEchoes(said) != said {
    let again = read(doubled(cg))
    if again.joined(separator: " ") == withoutEchoes(said) { lines = again }
}
for line in lines { print(line) }
