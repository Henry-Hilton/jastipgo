# macos/Runner/MainFlutterWindow.swift

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/macos/Runner/MainFlutterWindow.swift)

15 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | import Cocoa
     | // Loads or exposes Cocoa for this file. Moving the dependency requires updating this reference.
   2 | import FlutterMacOS
     | // Loads or exposes FlutterMacOS for this file. Moving the dependency requires updating this reference.
   3 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   4 | class MainFlutterWindow: NSWindow {
     | // Declares MainFlutterWindow and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
   5 |   override func awakeFromNib() {
     | // Continues the surrounding declaration or expression near class MainFlutterWindow: NSWindow {. This value or token is interpreted with the adjacent lines.
   6 |     let flutterViewController = FlutterViewController()
     | // Initializes flutterViewController from FlutterViewController(). Changing that initial value changes what later reads and calculations receive.
   7 |     let windowFrame = self.frame
     | // Initializes windowFrame from self.frame. Changing that initial value changes what later reads and calculations receive.
   8 |     self.contentViewController = flutterViewController
     | // Updates self.contentViewController using flutterViewController. Later reads see this changed value.
   9 |     self.setFrame(windowFrame, display: true)
     | // Calls or declares self.setFrame with the shown arguments. Different inputs can change its result, selection or side effects.
  10 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  11 |     RegisterGeneratedPlugins(registry: flutterViewController)
     | // Calls or declares RegisterGeneratedPlugins with the shown arguments. Different inputs can change its result, selection or side effects.
  12 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  13 |     super.awakeFromNib()
     | // Calls or declares super.awakeFromNib with the shown arguments. Different inputs can change its result, selection or side effects.
  14 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  15 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
