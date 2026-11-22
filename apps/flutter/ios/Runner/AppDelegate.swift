import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    // One screen can be opened directly by launching the app with "-entry aria-label".
    // The Dart side asks for it over this channel when it starts.
    let launch = FlutterMethodChannel(name: "a11yprobe/launch", binaryMessenger: engineBridge.applicationRegistrar.messenger())
    launch.setMethodCallHandler { call, result in
      let args = ProcessInfo.processInfo.arguments
      switch call.method {
      case "entry":
        if let i = args.firstIndex(of: "-entry"), i + 1 < args.count { result(args[i + 1]) } else { result(nil) }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}
