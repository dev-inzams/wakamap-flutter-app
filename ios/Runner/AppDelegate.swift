import Flutter
import GoogleMaps
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // 1) CI/system env, 2) --dart-define values, 3) empty fallback.
    let mapsApiKey =
      ProcessInfo.processInfo.environment["GOOGLE_MAPS_API_KEY"]
      ?? findMapApiKeyFromDartDefines("GOOGLE_MAPS_API_KEY")
      ?? findMapApiKeyFromDartDefines("GOOGLE_API_KEY")
      ?? ""

    if !mapsApiKey.isEmpty {
      GMSServices.provideAPIKey(mapsApiKey)
    }

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func findMapApiKeyFromDartDefines(_ defineKey: String) -> String? {
    guard let dartDefinesRaw = Bundle.main.infoDictionary?["DART_DEFINES"] as? String else {
      return nil
    }

    let base64EncodedDartDefines = dartDefinesRaw.components(separatedBy: ",")
    for encodedDefine in base64EncodedDartDefines {
      guard let data = Data(base64Encoded: encodedDefine),
        let decoded = String(data: data, encoding: .utf8)
      else {
        continue
      }

      let values = decoded.components(separatedBy: "=")
      if values.count == 2 && values[0] == defineKey {
        return values[1]
      }
    }

    return nil
  }
}
