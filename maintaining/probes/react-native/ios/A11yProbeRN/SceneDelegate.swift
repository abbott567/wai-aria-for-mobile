import React
import React_RCTAppDelegate
import ReactAppDependencyProvider
import UIKit

class SceneDelegate: RCTDefaultReactNativeFactoryDelegate, UIWindowSceneDelegate {
  var window: UIWindow?
  var reactNativeFactory: RCTReactNativeFactory?

  func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    guard let windowScene = scene as? UIWindowScene else {
      return
    }

    dependencyProvider = RCTAppDependencyProvider()
    reactNativeFactory = RCTReactNativeFactory(delegate: self)
    window = UIWindow(windowScene: windowScene)
    
    #if DEBUG
    let devMenuConfiguration = RCTDevMenuConfiguration(
      devMenuEnabled: true,
      shakeGestureEnabled: true,
      keyboardShortcutsEnabled: true
    )
    reactNativeFactory?.devMenuConfiguration = devMenuConfiguration
    #endif
    
    reactNativeFactory?.startReactNative(
      withModuleName: "A11yProbeRN",
      in: window,
      connectionOptions: connectionOptions
    )

    // The recorder: moves VoiceOver through the screen when the app is launched with --walk or --activate.
    ProbeDriver.startIfRequested()

   
  }

  func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
    RCTLinkingManager.scene(scene, openURLContexts: URLContexts)
  }

  func scene(_ scene: UIScene, continue userActivity: NSUserActivity) {
    RCTLinkingManager.scene(scene, continue: userActivity)
  }

  override func bundleURL() -> URL? {
    #if DEBUG
    RCTBundleURLProvider.sharedSettings().jsBundleURL(forBundleRoot: "index")
    #else
    Bundle.main.url(forResource: "main", withExtension: "jsbundle")
    #endif
  }
}

// >>> ProbeDriver
// Drives VoiceOver from inside the app, for the caption-panel recordings. All four iPhone probes use it.
// The one true copy is maintaining/probes/shared/ProbeDriver.swift. The SwiftUI and UIKit apps compile that file
// directly. The React Native and Flutter apps carry a copy, which maintaining/probes/shared/copy-driver.py
// refreshes, so run that script after editing and rebuild all four.
//
// The app opens the entry's screen itself. Then, from the launch arguments:
//   --walk                                   focus every element on the screen in turn
//   --activate "label prefix" [count] [nth]  focus the element whose label starts with the prefix (the nth such,
//                                            default 1), then activate it like a double tap, count times. When no
//                                            label starts with it, one that contains it will do
//   --debug-frames                           with --walk: first list what the driver can see and where, for when a
//                                            walk misses something
// Progress goes to the system log under subsystem "a11yprobe", which the Mac streams with pymobiledevice3,
// and to stdout, where `devicectl device process launch --console` shows it without a tunnel.
import os
import UIKit

enum ProbeDriver {
    static let log = Logger(subsystem: "a11yprobe", category: "driver")

    /// How long each element keeps VoiceOver's cursor. The recorder screenshots the Caption Panel half a second
    /// before this runs out, so it has to outlast the longest announcement, hint included.
    static let dwell: TimeInterval = 4.5

    static func mark(_ s: String) {
        log.notice("MARK \(s, privacy: .public)")
        print("MARK \(s)"); fflush(stdout)
    }

    static func startIfRequested() {
        let args = CommandLine.arguments
        guard let i = args.firstIndex(where: { $0 == "--walk" || $0 == "--activate" }) else { return }
        let mode = args[i]
        let rest = Array(args.dropFirst(i + 1))
        // Nothing touches the screen during a recording, so without this the phone locks itself part way through a batch.
        UIApplication.shared.isIdleTimerDisabled = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            // Landscape gives the Caption Panel twice the width, so long captions are not clipped.
            if #available(iOS 16.0, *), let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                scene.requestGeometryUpdate(.iOS(interfaceOrientations: .landscapeRight)) { _ in }
            }
        }
        // Start once VoiceOver has finished announcing the rotation, or that announcement becomes the first caption.
        DispatchQueue.main.asyncAfter(deadline: .now() + 7) {
            if mode == "--walk" {
                walk()
            } else {
                activate(prefix: rest.first ?? "", count: Int(rest.dropFirst().first ?? "1") ?? 1, nth: Int(rest.dropFirst(2).first ?? "1") ?? 1)
            }
        }
    }

    static var window: UIWindow? {
        UIApplication.shared.connectedScenes.compactMap { ($0 as? UIWindowScene)?.keyWindow }.first
    }

    /// Every accessibility element reachable from the window, in top-to-bottom order.
    static func elements() -> [NSObject] {
        var out: [NSObject] = []
        var seen = Set<ObjectIdentifier>()
        func visit(_ obj: NSObject, _ depth: Int) {
            guard depth < 60, seen.insert(ObjectIdentifier(obj)).inserted else { return }
            if let v = obj as? UIView, v.isHidden || v.alpha == 0 { return }
            if obj.accessibilityElementsHidden { return }      // hidden from VoiceOver with everything inside it
            if obj.isAccessibilityElement { out.append(obj); return }
            if let els = obj.accessibilityElements as? [NSObject], !els.isEmpty { els.forEach { visit($0, depth + 1) }; return }
            // A container that answers by count and index, as Flutter's does.
            let n = obj.accessibilityElementCount()
            if n != NSNotFound && n > 0 {
                for i in 0..<n { if let el = obj.accessibilityElement(at: i) as? NSObject { visit(el, depth + 1) } }
                return
            }
            (obj as? UIView)?.subviews.forEach { visit($0, depth + 1) }
        }
        if let w = window { visit(w, 0) }
        return out.sorted { a, b in
            let fa = a.accessibilityFrame, fb = b.accessibilityFrame
            return abs(fa.minY - fb.minY) > 4 ? fa.minY < fb.minY : fa.minX < fb.minX
        }
    }

    static func label(_ e: NSObject) -> String {
        (e.accessibilityLabel ?? "").isEmpty ? (e.accessibilityValue ?? "") : (e.accessibilityLabel ?? "")
    }

    /// The buttons in the bar at the top of every entry's screen: Back, and Guidance, which opens the entry's
    /// documentation. Neither is part of the entry, so both are left out. React Native and Flutter draw their own
    /// bar and call the buttons "Back" and "Guidance". In SwiftUI and UIKit they are in the navigation bar, where
    /// Back is named after the screen it goes back to.
    static func isBackButton(_ e: NSObject) -> Bool {
        guard e.accessibilityTraits.contains(.button) else { return false }
        if label(e) == "Back" || label(e) == "Guidance" { return true }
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
        if let s = v as? UIScrollView, s.contentSize.height > s.bounds.height + 2 { return s }
        for sub in v.subviews { if let s = findScroll(sub) { return s } }
        return nil
    }

    static func walk() {
        var seen = Set<String>()
        var lastY: CGFloat = -1   // only move forward down the page; adjusted when we scroll
        var scrolled: CGFloat = 0
        var scrollView: UIScrollView? { window.flatMap { findScroll($0) } }
        mark("walk start")
        if CommandLine.arguments.contains("--debug-frames"), let w = window {
            mark("window \(Int(w.bounds.width))x\(Int(w.bounds.height))")
            for e in elements().prefix(14) { let f = e.accessibilityFrame; mark("sees \(label(e)) at x\(Int(f.minX)) y\(Int(f.minY)) \(Int(f.width))x\(Int(f.height))") }
        }
        /// The next element not yet visited. `margin` keeps clear of the Caption Panel at the foot of the screen.
        func nextElement(margin: CGFloat) -> NSObject? {
            for e in elements() {
                let frame = e.accessibilityFrame
                guard let w = window, frame.minY >= 0, frame.maxY <= w.bounds.height - margin, frame.minY >= lastY - 4, !isBackButton(e) else { continue }
                let key = "\(label(e))|\(type(of: e))|\(e.accessibilityValue ?? "")|\(Int((frame.minY + scrolled) / 8))|\(Int(frame.minX / 8))"
                if seen.contains(key) { continue }
                seen.insert(key)
                return e
            }
            return nil
        }
        func visit(_ e: NSObject) {
            lastY = e.accessibilityFrame.minY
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

    /// The controls a label asks for, in screen order. A label can open with a drawn symbol ("☑ Agree to terms") or a
    /// state word ("collapsed, Show details"), so when nothing starts with the words, anything containing them counts.
    static func found(_ prefix: String) -> [NSObject] {
        let want = prefix.lowercased()
        let all = elements().filter { !isBackButton($0) }
        let starts = all.filter { label($0).lowercased().hasPrefix(want) }
        return starts.isEmpty ? all.filter { label($0).lowercased().contains(want) } : starts
    }

    static func activate(prefix: String, count: Int, nth: Int) {
        mark("activate start \(prefix)")
        var tries = 0
        func attempt() {
            let matches = found(prefix)
            if matches.count >= nth {
                let e = matches[nth - 1]
                mark("focus \(label(e))")
                focus(e)
                var n = 0
                func press() {
                    guard n < count else {
                        // Move VoiceOver's cursor to another element and back, so it reads the control as it now is.
                        DispatchQueue.main.asyncAfter(deadline: .now() + dwell) {
                            if let other = elements().first(where: { $0 !== e && !isBackButton($0) && !label($0).isEmpty }) { mark("away to \(label(other))"); focus(other) }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                                // The framework may have rebuilt the element when its state changed, so find it again.
                                let again = found(prefix)
                                mark("refocus"); focus(again.count >= nth ? again[nth - 1] : e)
                                DispatchQueue.main.asyncAfter(deadline: .now() + dwell) { mark("activate end") }
                            }
                        }
                        return
                    }
                    n += 1
                    DispatchQueue.main.asyncAfter(deadline: .now() + dwell) {
                        mark("press \(n)")
                        // The same element may have been rebuilt by an earlier press.
                        let now = found(prefix)
                        let target = now.count >= nth ? now[nth - 1] : e
                        var how = "accessibilityActivate"
                        // A SwiftUI or Flutter control acts on accessibilityActivate(). A UIKit control declines it, because
                        // VoiceOver presses those with a simulated touch, so send the control's own action instead.
                        if !target.accessibilityActivate() {
                            how = "nothing: the element declined accessibilityActivate"
                            if let toggle = target as? UISwitch { toggle.setOn(!toggle.isOn, animated: true); toggle.sendActions(for: .valueChanged); how = "flipping the switch" }
                            else if let control = target as? UIControl { control.sendActions(for: .touchUpInside); how = "touchUpInside" }
                        }
                        mark("how: \(type(of: target)) by \(how); value now \(target.accessibilityValue ?? "none")")
                        press()
                    }
                }
                press()
            } else if tries < 20, let w = window, let sv = findScroll(w) {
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
// <<< ProbeDriver
