import Flutter
import UIKit

class NativeGlassSurfaceFactory: NSObject, FlutterPlatformViewFactory {
	private var messenger: FlutterBinaryMessenger

	init(messenger: FlutterBinaryMessenger) {
		self.messenger = messenger
		super.init()
	}

	func create(withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?)
		-> FlutterPlatformView
	{
		return NativeGlassSurfacePlatformView(
			frame: frame,
			viewId: viewId,
			args: args
		)
	}

	func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
		return FlutterStandardMessageCodec.sharedInstance()
	}
}

class NativeGlassSurfacePlatformView: NSObject, FlutterPlatformView {
	private let hostView: UIView

	init(frame: CGRect, viewId: Int64, args: Any?) {
		let dict = args as? [String: Any] ?? [:]
		let cornerRadius = dict["cornerRadius"] as? Double ?? 0
		let isDark = dict["isDark"] as? Bool ?? false
		let isInteractive = dict["isInteractive"] as? Bool ?? false

		hostView = UIView(frame: frame)
		hostView.backgroundColor = .clear
		hostView.isOpaque = false

		super.init()

		if #available(iOS 26, *) {
			hostView.overrideUserInterfaceStyle = isDark ? .dark : .light

			let glassEffect = UIGlassEffect()
			glassEffect.isInteractive = isInteractive
			let effectView = UIVisualEffectView(effect: glassEffect)
			effectView.frame = hostView.bounds
			effectView.autoresizingMask = [UIView.AutoresizingMask.flexibleWidth, UIView.AutoresizingMask.flexibleHeight]
			effectView.layer.cornerRadius = CGFloat(cornerRadius)
			effectView.clipsToBounds = true
			hostView.addSubview(effectView)
		}
	}

	func view() -> UIView {
		return hostView
	}
}

enum NativeGlassConfig {
	static func uiColor(from argb: NSNumber?) -> UIColor {
		guard let argb else { return .label }
		let value = argb.intValue
		let a = CGFloat((value >> 24) & 0xFF) / 255.0
		let r = CGFloat((value >> 16) & 0xFF) / 255.0
		let g = CGFloat((value >> 8) & 0xFF) / 255.0
		let b = CGFloat(value & 0xFF) / 255.0
		return UIColor(red: r, green: g, blue: b, alpha: a)
	}
}
