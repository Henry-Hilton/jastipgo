# ios/Runner/AppDelegate.swift

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/AppDelegate.swift)

16 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | import Flutter
     | // Loads or exposes Flutter for this file. Moving the dependency requires updating this reference.
   2 | import UIKit
     | // Loads or exposes UIKit for this file. Moving the dependency requires updating this reference.
   3 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   4 | @main
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
   5 | @objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
     | // Continues the surrounding declaration or expression near @main. This value or token is interpreted with the adjacent lines.
   6 |   override func application(
     | // Continues the surrounding declaration or expression near @objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {. This value or token is interpreted with the adjacent lines.
   7 |     _ application: UIApplication,
     | // Continues the surrounding declaration or expression near override func application(. This value or token is interpreted with the adjacent lines.
   8 |     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
     | // Continues the surrounding declaration or expression near _ application: UIApplication,. This value or token is interpreted with the adjacent lines.
   9 |   ) -> Bool {
     | // Continues the surrounding declaration or expression near didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?. This value or token is interpreted with the adjacent lines.
  10 |     return super.application(application, didFinishLaunchingWithOptions: launchOptions)
     | // Exits this function or callback with super.application(application, didFinishLaunchingWithOptions: launchOptions). Its caller uses this return value or depends on the early exit.
  11 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  12 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  13 |   func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
     | // Calls or declares didInitializeImplicitFlutterEngine with the shown arguments. Different inputs can change its result, selection or side effects.
  14 |     GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
     | // Calls or declares GeneratedPluginRegistrant.register with the shown arguments. Different inputs can change its result, selection or side effects.
  15 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  16 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
