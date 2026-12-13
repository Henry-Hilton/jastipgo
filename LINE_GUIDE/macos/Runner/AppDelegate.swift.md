# macos/Runner/AppDelegate.swift

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/macos/Runner/AppDelegate.swift)

13 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | import Cocoa
     | // Loads or exposes Cocoa for this file. Moving the dependency requires updating this reference.
   2 | import FlutterMacOS
     | // Loads or exposes FlutterMacOS for this file. Moving the dependency requires updating this reference.
   3 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   4 | @main
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
   5 | class AppDelegate: FlutterAppDelegate {
     | // Declares AppDelegate and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
   6 |   override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
     | // Continues the surrounding declaration or expression near class AppDelegate: FlutterAppDelegate {. This value or token is interpreted with the adjacent lines.
   7 |     return true
     | // Exits this function or callback with true. Its caller uses this return value or depends on the early exit.
   8 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
   9 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  10 |   override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
     | // Provides override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  11 |     return true
     | // Exits this function or callback with true. Its caller uses this return value or depends on the early exit.
  12 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  13 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
