import SwiftUI
import UIKit
import os

/// Drives VoiceOver from inside the app, for the caption-panel recordings.
/// Launch arguments:
///   --entry NAME                                   open that entry's screen, for example --entry aria-live
///   --walk NAME                                    open the entry and focus every element on its screen in turn
///   --activate NAME FRAMEWORK "label prefix" [count] [nth]
///                                                  open the entry, focus the element under that framework's heading whose
///                                                  label starts with the prefix (the nth such, default 1), then activate
///                                                  it like a double tap, count times
/// FRAMEWORK is SwiftUI or UIKit. Progress goes to the system log under subsystem "a11yprobe", which the Mac
/// streams with pymobiledevice3.
enum Driver {
    static let log = Logger(subsystem: "a11yprobe", category: "driver")
    static let frameworks = ["SwiftUI", "UIKit"]

    /// Writes a marker to the system log, where the recorder reads it, and to stdout, where
    /// `devicectl device process launch --console` shows it without a tunnel.
    static func mark(_ s: String) {
        log.notice("MARK \(s, privacy: .public)")
        print("MARK \(s)"); fflush(stdout)
    }

    /// The entry named on the command line, so the home screen can open straight onto it.
    static var entryToOpen: Int? {
        let args = CommandLine.arguments
        guard let i = args.firstIndex(where: { ["--entry", "--walk", "--activate"].contains($0) }), i + 1 < args.count else { return nil }
        return (stateEntries + roleEntries).first { $0.name == args[i + 1] }?.id
    }

    static func startIfRequested() {
        let args = CommandLine.arguments
        guard let i = args.firstIndex(where: { $0 == "--walk" || $0 == "--activate" }) else { return }
        let mode = args[i]
        let rest = Array(args.dropFirst(i + 2))     // what follows the entry number
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            // Landscape gives the Caption Panel twice the width, so long captions are not clipped.
            if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                scene.requestGeometryUpdate(.iOS(interfaceOrientations: .landscapeRight)) { _ in }
            }
        }
        // Start once VoiceOver has finished announcing the rotation, or that announcement becomes the first caption.
        DispatchQueue.main.asyncAfter(deadline: .now() + 6) {
            if mode == "--walk" {
                walk()
            } else {
                activate(framework: rest.first ?? "", prefix: rest.dropFirst().first ?? "",
                         count: Int(rest.dropFirst(2).first ?? "1") ?? 1, nth: Int(rest.dropFirst(3).first ?? "1") ?? 1)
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

    /// The framework an element is the heading for, if it is one of the screen's framework headings.
    static func frameworkHeading(_ e: NSObject) -> String? {
        guard e.accessibilityTraits.contains(.header) else { return nil }
        return frameworks.first { $0.caseInsensitiveCompare(label(e)) == .orderedSame }
    }

    /// How long each element keeps VoiceOver's cursor. The recorder screenshots the Caption Panel half a second before this runs out,
    /// so this has to outlast the longest announcement, hint included; a caption caught mid-speech has one word
    /// highlighted, which OCR reads badly.
    static let dwell: TimeInterval = 4.5

    /// The navigation bar's back button, which is on every entry's screen and is not part of the entry.
    static func isBackButton(_ e: NSObject) -> Bool {
        guard e.accessibilityTraits.contains(.button) else { return false }
        var node: AnyObject? = e
        while let n = node {
            if n is UINavigationBar { return true }
            node = (n as? UIView)?.superview ?? (n as? UIAccessibilityElement)?.accessibilityContainer as AnyObject?
        }
        return false
    }

    static func focus(_ e: NSObject) {
        UIAccessibility.post(notification: .layoutChanged, argument: e)
    }

    static func findScroll(_ v: UIView) -> UIScrollView? {
        if let s = v as? UIScrollView, s.contentSize.height > s.bounds.height { return s }
        for sub in v.subviews { if let s = findScroll(sub) { return s } }
        return nil
    }

    static func walk() {
        var seen = Set<String>()
        var lastY: CGFloat = -1   // only move forward down the page; adjusted when we scroll
        var scrolled: CGFloat = 0
        var scrollView: UIScrollView? { window.flatMap { findScroll($0) } }
        mark("walk start \((stateEntries + roleEntries).first { $0.id == entryToOpen }?.name ?? "home")")
        /// The next element not yet visited. `margin` keeps clear of the Caption Panel at the foot of the screen.
        func nextElement(margin: CGFloat) -> NSObject? {
            for e in elements() {
                let frame = e.accessibilityFrame
                guard let w = window, frame.minY >= 0, frame.maxY <= w.bounds.height - margin, frame.minY >= lastY - 4, !isBackButton(e) else { continue }
                // Keyed by position on the page as well as by label, because both frameworks can carry the same label.
                let key = "\(label(e))|\(type(of: e))|\(e.accessibilityValue ?? "")|\(Int((frame.minY + scrolled) / 8))"
                if seen.contains(key) { continue }
                seen.insert(key)
                return e
            }
            return nil
        }
        func visit(_ e: NSObject) {
            lastY = e.accessibilityFrame.minY
            if let f = frameworkHeading(e) { mark("framework \(f)") }
            mark("focus \(label(e))")
            focus(e)
            DispatchQueue.main.asyncAfter(deadline: .now() + dwell, execute: step)
        }
        func step() {
            if let e = nextElement(margin: 80) {
                visit(e)
            } else if let sv = scrollView, sv.contentOffset.y + sv.bounds.height < sv.contentSize.height - 2 {
                let target = min(sv.contentOffset.y + sv.bounds.height * 0.45, sv.contentSize.height - sv.bounds.height)
                let moved = target - sv.contentOffset.y
                lastY -= moved; scrolled += moved
                sv.setContentOffset(CGPoint(x: 0, y: target), animated: false)
                mark("scroll \(Int(target))")
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.2, execute: step)
            } else if let e = nextElement(margin: 0) {
                // A short screen cannot scroll, so its last rows sit in the band the Caption Panel covers. Take them anyway.
                visit(e)
            } else {
                mark("walk end")
            }
        }
        step()
    }

    static func activate(framework: String, prefix: String, count: Int, nth: Int) {
        mark("activate start \(framework) \(prefix)")
        var tries = 0
        var current = ""      // the framework heading most recently passed; kept across scrolls
        func attempt() {
            var matches = 0
            var hit: NSObject? = nil
            for e in elements() {
                if let f = frameworkHeading(e) { current = f; continue }
                if current.caseInsensitiveCompare(framework) == .orderedSame && label(e).lowercased().hasPrefix(prefix.lowercased()) {
                    matches += 1
                    if matches == nth { hit = e; break }
                }
            }
            if let e = hit {
                mark("focus \(label(e))")
                focus(e)
                var n = 0
                func press() {
                    guard n < count else {
                        // Move VoiceOver's cursor to another element and back, so it reads the control as it now is.
                        // Focusing the element it is already on says nothing.
                        DispatchQueue.main.asyncAfter(deadline: .now() + dwell) {
                            if let other = elements().first(where: { $0 !== e && !isBackButton($0) && !label($0).isEmpty }) { mark("away to \(label(other))"); focus(other) }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                                mark("refocus"); focus(e)
                                DispatchQueue.main.asyncAfter(deadline: .now() + dwell) { mark("activate end") }
                            }
                        }
                        return
                    }
                    n += 1
                    DispatchQueue.main.asyncAfter(deadline: .now() + dwell) {
                        mark("press \(n)")
                        // A SwiftUI control acts on accessibilityActivate(). A UIKit control declines it, because VoiceOver
                        // presses those with a simulated touch, so send the control's own touch-up action instead.
                        var how = "accessibilityActivate"
                        if !e.accessibilityActivate() {
                            how = "nothing: the element declined accessibilityActivate and is not a UIControl"
                            if let toggle = e as? UISwitch { toggle.setOn(!toggle.isOn, animated: true); toggle.sendActions(for: .valueChanged); how = "flipping the switch" }
                            else if let control = e as? UIControl { control.sendActions(for: .touchUpInside); how = "touchUpInside" }
                        }
                        mark("how: \(type(of: e)) by \(how); value now \(e.accessibilityValue ?? "none")")   // for the console; not screenshotted
                        press()
                    }
                }
                press()
            } else if tries < 20, let sv = window.flatMap({ findScroll($0) }) {
                tries += 1
                let target = min(sv.contentOffset.y + sv.bounds.height * 0.45, sv.contentSize.height - sv.bounds.height)
                if target <= sv.contentOffset.y { mark("activate end, not found"); return }
                sv.setContentOffset(CGPoint(x: 0, y: target), animated: false)
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0, execute: attempt)
            } else { mark("activate end, not found") }
        }
        attempt()
    }
}
