import Flutter
import UIKit

enum NativeGlassRegistrar {
  static func register(with registry: FlutterPluginRegistry) {
    guard let registrar = registry.registrar(forPlugin: "NativeGlass") else {
      return
    }

    let channel = FlutterMethodChannel(
      name: "native_liquid_tab_bar",
      binaryMessenger: registrar.messenger()
    )
    channel.setMethodCallHandler { call, result in
      if call.method == "isLiquidGlassSupported" {
        if #available(iOS 26, *) {
          result(true)
        } else {
          result(false)
        }
      } else {
        result(FlutterMethodNotImplemented)
      }
    }

    let tabBarFactory = NativeTabBarFactory(messenger: registrar.messenger())
    registrar.register(tabBarFactory, withId: "NativeTabBar")

    let buttonFactory = NativeGlassButtonFactory(messenger: registrar.messenger())
    registrar.register(buttonFactory, withId: "NativeGlassButton")

    let surfaceFactory = NativeGlassSurfaceFactory(messenger: registrar.messenger())
    registrar.register(surfaceFactory, withId: "NativeGlassSurface")
  }
}
