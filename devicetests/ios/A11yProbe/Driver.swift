import SwiftUI
import UIKit
import os

/// Drives VoiceOver from inside the app, for the caption-panel transcript.
/// Launch arguments:  --walk [from] [to]   focus every accessibility element in turn (sections from..to)
///                    --activate "label prefix" [count]   focus the element, then activate it like a double tap
/// Progress goes to the system log under subsystem "a11yprobe", which the Mac streams with pymobiledevice3.
enum Driver {
    static let log = Logger(subsystem: "a11yprobe", category: "driver")
    static let sectionPattern = try! NSRegularExpression(pattern: "^(\\d+)\\. ")

    static func startIfRequested() {
        let args = CommandLine.arguments
        guard let i = args.firstIndex(where: { $0 == "--walk" || $0 == "--activate" }) else { return }
        let mode = args[i]
        let rest = Array(args[(i + 1)...])
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            // Landscape gives the Caption Panel twice the width, so long captions are not clipped.
            if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                scene.requestGeometryUpdate(.iOS(interfaceOrientations: .landscapeRight)) { _ in }
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 4) {
            if mode == "--walk" {
                walk(from: Int(rest.first ?? "1") ?? 1, to: Int(rest.dropFirst().first ?? "44") ?? 44)
            } else {
                activate(prefix: rest.first ?? "", count: Int(rest.dropFirst().first ?? "1") ?? 1)
            }
        }
    }

    static var window: UIWindow? {
        UIApplication.shared.connectedScenes.compactMap { ($0 as? UIWindowScene)?.keyWindow }.first
    }

    /// Every accessibility element reachable from the window, in top-to-bottom order.
    static func elements() -> [NSObject] {
        var out: [NSObject] = []
        func visit(_ obj: NSObject) {
            if let v = obj as? UIView {
                if v.isHidden || v.alpha == 0 { return }
                if v.isAccessibilityElement { out.append(v); return }
                if let els = v.accessibilityElements as? [NSObject], !els.isEmpty { els.forEach(visit); return }
                v.subviews.forEach(visit)
            } else {
                if obj.isAccessibilityElement { out.append(obj) }
                else if let els = obj.accessibilityElements as? [NSObject] { els.forEach(visit) }
            }
        }
        if let w = window { visit(w) }
        return out.sorted { a, b in
            let fa = a.accessibilityFrame, fb = b.accessibilityFrame
            return abs(fa.minY - fb.minY) > 4 ? fa.minY < fb.minY : fa.minX < fb.minX
        }
    }

    static func label(_ e: NSObject) -> String {
        (e.accessibilityLabel ?? "").isEmpty ? (e.accessibilityValue ?? "") : (e.accessibilityLabel ?? "")
    }

    static func section(of text: String) -> Int? {
        let r = NSRange(text.startIndex..., in: text)
        guard let m = sectionPattern.firstMatch(in: text, range: r), let g = Range(m.range(at: 1), in: text) else { return nil }
        return Int(text[g])
    }

    static func focus(_ e: NSObject) {
        UIAccessibility.post(notification: .layoutChanged, argument: e)
    }

    static func walk(from: Int, to: Int) {
        var current = 0
        var seen = Set<String>()
        var lastY: CGFloat = -1   // only move forward down the page; adjusted when we scroll
        var scrollView: UIScrollView? { window.flatMap { findScroll($0) } }
        log.notice("MARK walk start \(from) \(to)")
        func step() {
            let els = elements()
            var next: NSObject? = nil
            for e in els {
                let l = label(e)
                let frame = e.accessibilityFrame
                guard let w = window, frame.minY >= 0, frame.maxY <= w.bounds.height - 80, frame.minY >= lastY - 4 else { continue }
                if let s = section(of: l), s > current { current = s; log.notice("MARK section \(s)") }
                let key = "\(current)|\(l)|\(type(of: e))|\(e.accessibilityValue ?? "")"
                if seen.contains(key) { continue }
                seen.insert(key)
                if current < from { continue }
                if current > to { log.notice("MARK walk end"); return }
                next = e; break
            }
            if let e = next {
                lastY = e.accessibilityFrame.minY
                log.notice("MARK focus \(label(e), privacy: .public)")
                focus(e)
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.4, execute: step)
            } else if let sv = scrollView, sv.contentOffset.y + sv.bounds.height < sv.contentSize.height - 2 {
                let target = min(sv.contentOffset.y + sv.bounds.height * 0.45, sv.contentSize.height - sv.bounds.height)
                lastY -= (target - sv.contentOffset.y)
                sv.setContentOffset(CGPoint(x: 0, y: target), animated: false)
                log.notice("MARK scroll \(Int(target))")
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.2, execute: step)
            } else {
                log.notice("MARK walk end")
            }
        }
        step()
    }

    static func findScroll(_ v: UIView) -> UIScrollView? {
        if let s = v as? UIScrollView, s.contentSize.height > s.bounds.height { return s }
        for sub in v.subviews { if let s = findScroll(sub) { return s } }
        return nil
    }

    static func activate(prefix: String, count: Int) {
        log.notice("MARK activate start \(prefix, privacy: .public)")
        var tries = 0
        func attempt() {
            if let e = elements().first(where: { label($0).lowercased().hasPrefix(prefix.lowercased()) }) {
                log.notice("MARK focus \(label(e), privacy: .public)")
                focus(e)
                var n = 0
                func press() {
                    guard n < count else {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.4) {
                            log.notice("MARK refocus"); focus(e)
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2.4) { log.notice("MARK activate end") }
                        }
                        return
                    }
                    n += 1
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.4) {
                        log.notice("MARK press \(n)")
                        _ = e.accessibilityActivate()
                        press()
                    }
                }
                press()
            } else if tries < 90, let sv = window.flatMap({ findScroll($0) }) {
                tries += 1
                let target = min(sv.contentOffset.y + sv.bounds.height * 0.45, sv.contentSize.height - sv.bounds.height)
                if target <= sv.contentOffset.y { log.notice("MARK activate end, not found"); return }
                sv.setContentOffset(CGPoint(x: 0, y: target), animated: false)
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0, execute: attempt)
            } else { log.notice("MARK activate end, not found") }
        }
        attempt()
    }
}
