import UIKit

// The UIKit probe: a home list of the 44 entries of the mapping, and one screen per entry.
// Each screen implements the options the entry's page recommends for UIKit and nothing else. The whole app is
// UIKit: a table view for the list, a view controller with a stack view for each entry, and no SwiftUI anywhere.
// Each entry's name matches its folder under src/attributes or src/roles; the build checks that they do.
// An entry's number only sets its place in the list. It is never shown.
//
// Opening one entry directly, for the recorder: launch arguments  -entry aria-live
// Adding  -guidance  opens that entry's Guidance screen on top of it.

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        ProbeDriver.startIfRequested()
        return true
    }

    func application(_ application: UIApplication, configurationForConnecting session: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let configuration = UISceneConfiguration(name: nil, sessionRole: session.role)
        configuration.delegateClass = SceneDelegate.self
        return configuration
    }
}

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }
        let navigation = UINavigationController(rootViewController: HomeViewController())
        // The entry named on the command line, so the app can open straight onto it.
        let args = CommandLine.arguments
        if let i = args.firstIndex(of: "-entry"), i + 1 < args.count, let entry = (stateEntries + roleEntries).first(where: { $0.name == args[i + 1] }) {
            navigation.pushViewController(EntryViewController(entry), animated: false)
            // With -guidance as well, the entry's Guidance screen opens on top of it, so it can be checked without a tap.
            if args.contains("-guidance") { navigation.pushViewController(GuidanceViewController(entry: entry.name), animated: false) }
        }
        window = UIWindow(windowScene: windowScene)
        window?.rootViewController = navigation
        window?.makeKeyAndVisible()
    }
}

/// One entry of the mapping: its place in the order, its name, and the views that implement it.
struct Entry {
    let id: Int          // the order only; people see the name
    let name: String
    let build: (EntryViewController) -> [UIView]
    init(_ id: Int, _ name: String, _ build: @escaping (EntryViewController) -> [UIView]) { self.id = id; self.name = name; self.build = build }
}

final class HomeViewController: UITableViewController {
    private let groups: [(title: String, entries: [Entry])] = [("States and properties", stateEntries), ("Roles", roleEntries)]

    init() { super.init(style: .insetGrouped) }
    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "ARIA UIKit"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "entry")
    }

    override func numberOfSections(in tableView: UITableView) -> Int { groups.count }
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { groups[section].entries.count }
    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? { groups[section].title }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "entry", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = groups[indexPath.section].entries[indexPath.row].name
        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        navigationController?.pushViewController(EntryViewController(groups[indexPath.section].entries[indexPath.row]), animated: true)
    }
}

/// One entry's screen: its name as the title, then its components down the page.
final class EntryViewController: UIViewController {
    let entry: Entry
    init(_ entry: Entry) { self.entry = entry; super.init(nibName: nil, bundle: nil) }
    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = entry.name
        navigationItem.largeTitleDisplayMode = .never
        // Opens the entry's documentation. It is not part of the entry, and the recorder leaves it out.
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Guidance", primaryAction: UIAction { [weak self] _ in
            guard let self else { return }
            self.navigationController?.pushViewController(GuidanceViewController(entry: self.entry.name), animated: true)
        })
        view.backgroundColor = .systemBackground
        let scroll = UIScrollView()
        scroll.alwaysBounceVertical = true
        let stack = UIStackView(arrangedSubviews: entry.build(self))
        stack.axis = .vertical; stack.alignment = .leading; stack.spacing = 14
        scroll.translatesAutoresizingMaskIntoConstraints = false
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll); scroll.addSubview(stack)
        let guide = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            scroll.topAnchor.constraint(equalTo: guide.topAnchor), scroll.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scroll.leadingAnchor.constraint(equalTo: guide.leadingAnchor), scroll.trailingAnchor.constraint(equalTo: guide.trailingAnchor),
            stack.topAnchor.constraint(equalTo: scroll.contentLayoutGuide.topAnchor, constant: 16),
            stack.bottomAnchor.constraint(equalTo: scroll.contentLayoutGuide.bottomAnchor, constant: -48),
            stack.leadingAnchor.constraint(equalTo: scroll.contentLayoutGuide.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: scroll.contentLayoutGuide.trailingAnchor, constant: -20),
            stack.widthAnchor.constraint(equalTo: scroll.frameLayoutGuide.widthAnchor, constant: -40),
        ])
    }
}
