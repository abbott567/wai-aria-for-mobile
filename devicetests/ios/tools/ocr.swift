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
let req = VNRecognizeTextRequest()
req.recognitionLevel = .accurate
req.usesLanguageCorrection = false
try VNImageRequestHandler(cgImage: cg, options: [:]).perform([req])
let obs = (req.results ?? []).sorted { $0.boundingBox.maxY > $1.boundingBox.maxY }
for o in obs { if let c = o.topCandidates(1).first { print(c.string) } }
