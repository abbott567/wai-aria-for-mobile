import SwiftUI

/// Says which of the page's options the next component implements, where SwiftUI has more than one.
/// The text is the option's name on the entry page.
struct Variant: View {
    let name: String
    init(_ name: String) { self.name = name }
    var body: some View { Text(name).font(.footnote).foregroundStyle(.secondary) }
}

enum AnnouncementPriority { case high, low, normal }

/// Post an announcement a moment after the tap. Posted synchronously inside the button's action, a low-priority
/// announcement was lost under VoiceOver's own re-reading of the button (iOS 27.0.1, 18 Nov 2026, by ear).
func announce(_ text: String, priority: AnnouncementPriority = .normal, after delay: TimeInterval = 1.0) {
    var s = AttributedString(text)
    switch priority {
    case .high: s.accessibilitySpeechAnnouncementPriority = .high
    case .low: s.accessibilitySpeechAnnouncementPriority = .low
    case .normal: break
    }
    DispatchQueue.main.asyncAfter(deadline: .now() + delay) { AccessibilityNotification.Announcement(s).post() }
}
