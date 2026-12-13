# ios/Runner/Info.plist

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Info.plist)

79 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | <?xml version="1.0" encoding="UTF-8"?>
     | // Provides XML/HTML document metadata, a comment marker or a declaration. Keep required header syntax intact.
   2 | <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
     | // Provides XML/HTML document metadata, a comment marker or a declaration. Keep required header syntax intact.
   3 | <plist version="1.0">
     | // Defines the plist element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   4 | <dict>
     | // Defines the dict element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   5 | 	<!-- Explains camera access to the user. iOS requires this key when the app uses the camera. -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   6 | 	<key>NSCameraUsageDescription</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   7 | 	<string>Ambil foto barang dan selfie saat check-in trip.</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   8 | 	<!-- Explains why the app needs photo selection access. -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   9 | 	<key>NSPhotoLibraryUsageDescription</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  10 | 	<string>Pilih foto barang untuk katalog trip.</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  11 | 	<!-- Explains foreground location access. Changing the text changes the prompt shown to users. -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  12 | 	<key>NSLocationWhenInUseUsageDescription</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  13 | 	<string>Simpan lokasi toko saat Anda melakukan check-in trip.</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  14 | 	<key>CADisableMinimumFrameDurationOnPhone</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  15 | 	<true/>
     | // Defines the true element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  16 | 	<key>CFBundleDevelopmentRegion</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  17 | 	<string>$(DEVELOPMENT_LANGUAGE)</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  18 | 	<key>CFBundleDisplayName</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  19 | 	<string>JasTipGo</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  20 | 	<key>CFBundleExecutable</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  21 | 	<string>$(EXECUTABLE_NAME)</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  22 | 	<key>CFBundleIdentifier</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  23 | 	<string>$(PRODUCT_BUNDLE_IDENTIFIER)</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  24 | 	<key>CFBundleInfoDictionaryVersion</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  25 | 	<string>6.0</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  26 | 	<key>CFBundleName</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  27 | 	<string>jastipgo</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  28 | 	<key>CFBundlePackageType</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  29 | 	<string>APPL</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  30 | 	<key>CFBundleShortVersionString</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  31 | 	<string>$(FLUTTER_BUILD_NAME)</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  32 | 	<key>CFBundleSignature</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  33 | 	<string>????</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  34 | 	<key>CFBundleVersion</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  35 | 	<string>$(FLUTTER_BUILD_NUMBER)</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  36 | 	<key>LSRequiresIPhoneOS</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  37 | 	<true/>
     | // Defines the true element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  38 | 	<key>UIApplicationSceneManifest</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  39 | 	<dict>
     | // Defines the dict element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  40 | 		<key>UIApplicationSupportsMultipleScenes</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  41 | 		<false/>
     | // Defines the false element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  42 | 		<key>UISceneConfigurations</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  43 | 		<dict>
     | // Defines the dict element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  44 | 			<key>UIWindowSceneSessionRoleApplication</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  45 | 			<array>
     | // Defines the array element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  46 | 				<dict>
     | // Defines the dict element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  47 | 					<key>UISceneClassName</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  48 | 					<string>UIWindowScene</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  49 | 					<key>UISceneConfigurationName</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  50 | 					<string>flutter</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  51 | 					<key>UISceneDelegateClassName</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  52 | 					<string>$(PRODUCT_MODULE_NAME).SceneDelegate</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  53 | 					<key>UISceneStoryboardFile</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  54 | 					<string>Main</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  55 | 				</dict>
     | // Closes the dict element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  56 | 			</array>
     | // Closes the array element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  57 | 		</dict>
     | // Closes the dict element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  58 | 	</dict>
     | // Closes the dict element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  59 | 	<key>UIApplicationSupportsIndirectInputEvents</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  60 | 	<true/>
     | // Defines the true element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  61 | 	<key>UILaunchStoryboardName</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  62 | 	<string>LaunchScreen</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  63 | 	<key>UIMainStoryboardFile</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  64 | 	<string>Main</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  65 | 	<key>UISupportedInterfaceOrientations</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  66 | 	<array>
     | // Defines the array element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  67 | 		<string>UIInterfaceOrientationPortrait</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  68 | 		<string>UIInterfaceOrientationLandscapeLeft</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  69 | 		<string>UIInterfaceOrientationLandscapeRight</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  70 | 	</array>
     | // Closes the array element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  71 | 	<key>UISupportedInterfaceOrientations~ipad</key>
     | // Defines the key element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  72 | 	<array>
     | // Defines the array element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  73 | 		<string>UIInterfaceOrientationPortrait</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  74 | 		<string>UIInterfaceOrientationPortraitUpsideDown</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  75 | 		<string>UIInterfaceOrientationLandscapeLeft</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  76 | 		<string>UIInterfaceOrientationLandscapeRight</string>
     | // Defines the string element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  77 | 	</array>
     | // Closes the array element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  78 | </dict>
     | // Closes the dict element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  79 | </plist>
     | // Closes the plist element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
````
