import SwiftUI
import UIKit

// MARK: - Screen furniture

/// One framework's components on an entry's screen, under a heading that names the framework.
struct Framework<Content: View>: View {
    let name: String
    let content: Content
    init(_ name: String, @ViewBuilder content: () -> Content) { self.name = name; self.content = content() }
    var body: some View { Section { content } header: { Text(name).textCase(nil) } }
}

/// Says which of the page's options the next component implements, where a framework has more than one.
/// The text is the option's name on the entry page.
struct Variant: View {
    let name: String
    init(_ name: String) { self.name = name }
    var body: some View { Text(name).font(.footnote).foregroundStyle(.secondary) }
}

/// Stands in where the app has no component for a framework yet.
struct NoComponent: View {
    let framework: String
    init(_ framework: String) { self.framework = framework }
    var body: some View { Text("No \(framework) component yet.").font(.footnote).foregroundStyle(.secondary) }
}

// MARK: - UIKit inside SwiftUI

/// Wraps any UIKit view for the UIKit options.
struct UIKitView<V: UIView>: UIViewRepresentable {
    let make: () -> V
    func makeUIView(context: Context) -> V { make() }
    func updateUIView(_ uiView: V, context: Context) {}
}

func uiButton(_ title: String, _ action: ((UIButton) -> Void)? = nil) -> UIButton {
    let b = UIButton(type: .system); b.setTitle(title, for: .normal)
    if let action { b.addAction(UIAction { _ in action(b) }, for: .touchUpInside) }
    return b
}

extension UIViewController { var topMost: UIViewController { presentedViewController?.topMost ?? self } }

func presentAlert(from view: UIView, title: String, cancel: String = "Cancel", confirm: String = "Delete") {
    let alert = UIAlertController(title: title, message: "This cannot be undone.", preferredStyle: .alert)
    alert.addAction(UIAlertAction(title: cancel, style: .cancel)); alert.addAction(UIAlertAction(title: confirm, style: .destructive))
    view.window?.rootViewController?.topMost.present(alert, animated: true)
}

/// UIKit: a custom popup for aria-haspopup, as an action sheet.
func presentSheet(from view: UIView, actions: [String]) {
    let sheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
    actions.forEach { sheet.addAction(UIAlertAction(title: $0, style: .default)) }
    sheet.addAction(UIAlertAction(title: "Cancel", style: .cancel))
    view.window?.rootViewController?.topMost.present(sheet, animated: true)
}

// MARK: - Announcements

enum AnnouncementPriority { case high, low, normal }

/// SwiftUI: post an announcement a moment after the tap. Posted synchronously inside the button's action, a
/// low-priority announcement was lost under VoiceOver's own re-reading of the button (iOS 27.0.1, 18 Nov 2026, by ear).
func announce(_ text: String, priority: AnnouncementPriority = .normal, after delay: TimeInterval = 1.0) {
    var s = AttributedString(text)
    switch priority {
    case .high: s.accessibilitySpeechAnnouncementPriority = .high
    case .low: s.accessibilitySpeechAnnouncementPriority = .low
    case .normal: break
    }
    DispatchQueue.main.asyncAfter(deadline: .now() + delay) { AccessibilityNotification.Announcement(s).post() }
}

/// UIKit: post an announcement a moment after the tap. Posted synchronously inside the button's action, the
/// announcement reached VoiceOver's Caption Panel but was never spoken (iOS 26, 13 Oct 2026, by ear).
func postAnnouncementLater(_ text: String, polite: Bool, after delay: TimeInterval = 1.0) {
    DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
        let s = NSAttributedString(string: text, attributes: polite ? [.accessibilitySpeechQueueAnnouncement: true] : [:])
        UIAccessibility.post(notification: .announcement, argument: s)
    }
}
