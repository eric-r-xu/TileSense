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
    let channel = FlutterMethodChannel(
      name: "tilesense/table_view", binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "getOrientation":
        result(UserDefaults.standard.bool(forKey: "faceOpponentTiles"))
      case "setOrientation":
        guard let enabled = call.arguments as? Bool else {
          result(FlutterError(code: "invalid_value", message: "Expected a boolean", details: nil))
          return
        }
        UserDefaults.standard.set(enabled, forKey: "faceOpponentTiles")
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}
