import Flutter
import UIKit
import GoogleMaps  // ⚡ Import Google Maps SDK

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    // ⚡ Initialize Google Maps SDK with your API key
    GMSServices.provideAPIKey("AIzaSyDeGb1bmvp8cOZdV7uh_lAOB1fpYXt86D0")

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
