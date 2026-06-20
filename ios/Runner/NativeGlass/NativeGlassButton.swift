import Flutter
import UIKit

class NativeGlassButtonFactory: NSObject, FlutterPlatformViewFactory {
	private var messenger: FlutterBinaryMessenger

	init(messenger: FlutterBinaryMessenger) {
		self.messenger = messenger
		super.init()
	}

	func create(withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?)
		-> FlutterPlatformView
	{
		return NativeGlassButtonPlatformView(
			frame: frame,
			viewId: viewId,
			args: args,
			messenger: messenger
		)
	}

	func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
		return FlutterStandardMessageCodec.sharedInstance()
	}
}

class NativeGlassButtonPlatformView: NSObject, FlutterPlatformView {
	private let hostView: UIView
	private let channel: FlutterMethodChannel

	init(frame: CGRect, viewId: Int64, args: Any?, messenger: FlutterBinaryMessenger) {
		self.channel = FlutterMethodChannel(
			name: "NativeGlassButton_\(viewId)",
			binaryMessenger: messenger
		)

		let dict = args as? [String: Any] ?? [:]
		let symbol = dict["symbol"] as? String ?? "chevron.left"
		let size = dict["size"] as? Double ?? 40.0
		let isDark = dict["isDark"] as? Bool ?? false
		let tintColor = NativeGlassConfig.uiColor(from: dict["tintColor"] as? NSNumber)

		hostView = UIView(frame: frame)
		hostView.backgroundColor = .clear
		hostView.isOpaque = false

		super.init()

		if #available(iOS 26, *) {
			overrideUserInterfaceStyle(on: hostView, isDark: isDark)

			var config = UIButton.Configuration.glass()
			config.image = UIImage(systemName: symbol)?.withConfiguration(
				UIImage.SymbolConfiguration(pointSize: size * 0.38, weight: .semibold)
			)
			config.baseForegroundColor = tintColor
			config.cornerStyle = .capsule

			let button = UIButton(configuration: config)
			button.translatesAutoresizingMaskIntoConstraints = false
			button.addTarget(self, action: #selector(handleTap), for: .touchUpInside)
			hostView.addSubview(button)

			NSLayoutConstraint.activate([
				button.leadingAnchor.constraint(equalTo: hostView.leadingAnchor),
				button.trailingAnchor.constraint(equalTo: hostView.trailingAnchor),
				button.topAnchor.constraint(equalTo: hostView.topAnchor),
				button.bottomAnchor.constraint(equalTo: hostView.bottomAnchor),
			])
		}
	}

	@objc private func handleTap() {
		channel.invokeMethod("pressed", arguments: nil)
	}

	func view() -> UIView {
		return hostView
	}

	private func overrideUserInterfaceStyle(on view: UIView, isDark: Bool) {
		view.overrideUserInterfaceStyle = isDark ? .dark : .light
	}
}
