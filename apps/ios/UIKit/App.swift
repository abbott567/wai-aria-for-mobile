import UIKit

// The UIKit test app: a home list of the attributes the guide covers, and one screen for each.
// The whole app is UIKit: a table view for the list, a view controller with a stack view for each screen, and no
// SwiftUI anywhere.
// An entry's number only sets its place in the list. It is never shown.
//
// To open one screen directly, launch with the arguments  -entry aria-label

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        true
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
        if let i = args.firstIndex(of: "-entry"), i + 1 < args.count, let entry = entries.first(where: { $0.name == args[i + 1] }) {
            navigation.pushViewController(EntryViewController(entry), animated: false)
        }
        window = UIWindow(windowScene: windowScene)
        window?.rootViewController = navigation
        window?.makeKeyAndVisible()
    }
}

/// One attribute: its place in the order, its name, and the views that show it.
struct Entry {
    let id: Int          // the order only; people see the name
    let name: String
    let build: (EntryViewController) -> [UIView]
    init(_ id: Int, _ name: String, _ build: @escaping (EntryViewController) -> [UIView]) { self.id = id; self.name = name; self.build = build }
}

final class HomeViewController: UITableViewController {

    init() { super.init(style: .insetGrouped) }
    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "ARIA UIKit"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "entry")
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { entries.count }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "entry", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = entries[indexPath.row].name
        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        navigationController?.pushViewController(EntryViewController(entries[indexPath.row]), animated: true)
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
