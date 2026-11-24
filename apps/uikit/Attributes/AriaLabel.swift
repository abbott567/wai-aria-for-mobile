import UIKit

/// The aria-label screen. Each example sits between its markers, which carry its caption.
func ariaLabel() -> [UIView] {
    var views: [UIView] = []

    views.append(caption("An icon with no text"))
    do {
        // example: An icon with no text
        let search = UIButton(type: .system)
        search.setImage(UIImage(systemName: "magnifyingglass"), for: .normal)
        search.accessibilityLabel = "Search"
        // end example

        views.append(search)
    }

    views.append(caption("Visible text replaced"))
    do {
        // example: Visible text replaced
        let close = UIButton(type: .system)
        close.setTitle("X", for: .normal)
        close.accessibilityLabel = "Close"
        // end example

        views.append(styled(close))
    }

    return views
}
