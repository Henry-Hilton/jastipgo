# JasTipGo line-by-line reference

Baseline commit 1ae4d32. Every file tracked at that revision is listed. Each text page pairs the actual source line with an explanation and what editing it can affect. Binary assets have path-specific notes because they contain no source lines.

Coverage: 112 text files, 10,037 lines, and 37 binary assets. Local credentials, generated build folders, and dependencies installed outside Git are outside this snapshot.

## Project setup and documentation

- [.gitignore](<.gitignore.md>) — 51 lines
- [.metadata](<.metadata.md>) — 45 lines
- [DEMO.md](<DEMO.md.md>) — 47 lines
- [README.md](<README.md.md>) — 110 lines
- [analysis_options.yaml](<analysis_options.yaml.md>) — 38 lines
- [pubspec.lock](<pubspec.lock.md>) — 858 lines
- [pubspec.yaml](<pubspec.yaml.md>) — 111 lines

## Android runner

- [android/.gitignore](<android/.gitignore.md>) — 14 lines
- [android/app/build.gradle.kts](<android/app/build.gradle.kts.md>) — 55 lines
- [android/app/src/debug/AndroidManifest.xml](<android/app/src/debug/AndroidManifest.xml.md>) — 7 lines
- [android/app/src/main/AndroidManifest.xml](<android/app/src/main/AndroidManifest.xml.md>) — 53 lines
- [android/app/src/main/kotlin/com/example/jastipgo/MainActivity.kt](<android/app/src/main/kotlin/com/example/jastipgo/MainActivity.kt.md>) — 5 lines
- [android/app/src/main/res/drawable-v21/launch_background.xml](<android/app/src/main/res/drawable-v21/launch_background.xml.md>) — 12 lines
- [android/app/src/main/res/drawable/launch_background.xml](<android/app/src/main/res/drawable/launch_background.xml.md>) — 12 lines
- [android/app/src/main/res/mipmap-hdpi/ic_launcher.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/android/app/src/main/res/mipmap-hdpi/ic_launcher.png) — binary asset, 544 bytes, PNG 72×72. Replacing it changes the image used at this asset path; keep the platform size and format.
- [android/app/src/main/res/mipmap-mdpi/ic_launcher.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/android/app/src/main/res/mipmap-mdpi/ic_launcher.png) — binary asset, 442 bytes, PNG 48×48. Replacing it changes the image used at this asset path; keep the platform size and format.
- [android/app/src/main/res/mipmap-xhdpi/ic_launcher.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/android/app/src/main/res/mipmap-xhdpi/ic_launcher.png) — binary asset, 721 bytes, PNG 96×96. Replacing it changes the image used at this asset path; keep the platform size and format.
- [android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png) — binary asset, 1,031 bytes, PNG 144×144. Replacing it changes the image used at this asset path; keep the platform size and format.
- [android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png) — binary asset, 1,443 bytes, PNG 192×192. Replacing it changes the image used at this asset path; keep the platform size and format.
- [android/app/src/main/res/values-night/styles.xml](<android/app/src/main/res/values-night/styles.xml.md>) — 18 lines
- [android/app/src/main/res/values/styles.xml](<android/app/src/main/res/values/styles.xml.md>) — 18 lines
- [android/app/src/profile/AndroidManifest.xml](<android/app/src/profile/AndroidManifest.xml.md>) — 7 lines
- [android/build.gradle.kts](<android/build.gradle.kts.md>) — 24 lines
- [android/gradle.properties](<android/gradle.properties.md>) — 6 lines
- [android/gradle/wrapper/gradle-wrapper.properties](<android/gradle/wrapper/gradle-wrapper.properties.md>) — 5 lines
- [android/settings.gradle.kts](<android/settings.gradle.kts.md>) — 26 lines

## Bundled assets

- [assets/fonts/DMSans.ttf](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/assets/fonts/DMSans.ttf) — binary asset, 240,164 bytes. DM Sans font loaded by pubspec.yaml. A replacement changes glyphs and spacing.
- [assets/fonts/OFL.txt](<assets/fonts/OFL.txt.md>) — 93 lines

## PHP service and database

- [backend/.htaccess](<backend/.htaccess.md>) — 10 lines
- [backend/api.php](<backend/api.php.md>) — 497 lines
- [backend/config.example.php](<backend/config.example.php.md>) — 14 lines
- [backend/core.php](<backend/core.php.md>) — 232 lines
- [backend/image.php](<backend/image.php.md>) — 21 lines
- [backend/images/.htaccess](<backend/images/.htaccess.md>) — 12 lines
- [backend/router.php](<backend/router.php.md>) — 25 lines
- [backend/schema.sql](<backend/schema.sql.md>) — 198 lines
- [backend/uploadimage.php](<backend/uploadimage.php.md>) — 5 lines

## iOS runner

- [ios/.gitignore](<ios/.gitignore.md>) — 34 lines
- [ios/Flutter/AppFrameworkInfo.plist](<ios/Flutter/AppFrameworkInfo.plist.md>) — 24 lines
- [ios/Flutter/Debug.xcconfig](<ios/Flutter/Debug.xcconfig.md>) — 1 lines
- [ios/Flutter/Release.xcconfig](<ios/Flutter/Release.xcconfig.md>) — 1 lines
- [ios/Runner.xcodeproj/project.pbxproj](<ios/Runner.xcodeproj/project.pbxproj.md>) — 647 lines
- [ios/Runner.xcodeproj/project.xcworkspace/contents.xcworkspacedata](<ios/Runner.xcodeproj/project.xcworkspace/contents.xcworkspacedata.md>) — 7 lines
- [ios/Runner.xcodeproj/project.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist](<ios/Runner.xcodeproj/project.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist.md>) — 8 lines
- [ios/Runner.xcodeproj/project.xcworkspace/xcshareddata/WorkspaceSettings.xcsettings](<ios/Runner.xcodeproj/project.xcworkspace/xcshareddata/WorkspaceSettings.xcsettings.md>) — 8 lines
- [ios/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme](<ios/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme.md>) — 119 lines
- [ios/Runner.xcworkspace/contents.xcworkspacedata](<ios/Runner.xcworkspace/contents.xcworkspacedata.md>) — 7 lines
- [ios/Runner.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist](<ios/Runner.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist.md>) — 8 lines
- [ios/Runner.xcworkspace/xcshareddata/WorkspaceSettings.xcsettings](<ios/Runner.xcworkspace/xcshareddata/WorkspaceSettings.xcsettings.md>) — 8 lines
- [ios/Runner/AppDelegate.swift](<ios/Runner/AppDelegate.swift.md>) — 16 lines
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json](<ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json.md>) — 122 lines
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024%401x.png) — binary asset, 10,932 bytes, PNG 1024×1024. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20@1x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20%401x.png) — binary asset, 295 bytes, PNG 20×20. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20@2x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20%402x.png) — binary asset, 406 bytes, PNG 40×40. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20@3x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20%403x.png) — binary asset, 450 bytes, PNG 60×60. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29@1x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29%401x.png) — binary asset, 282 bytes, PNG 29×29. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29@2x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29%402x.png) — binary asset, 462 bytes, PNG 58×58. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29@3x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29%403x.png) — binary asset, 704 bytes, PNG 87×87. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40@1x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40%401x.png) — binary asset, 406 bytes, PNG 40×40. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40@2x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40%402x.png) — binary asset, 586 bytes, PNG 80×80. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40@3x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40%403x.png) — binary asset, 862 bytes, PNG 120×120. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-60x60@2x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-60x60%402x.png) — binary asset, 862 bytes, PNG 120×120. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-60x60@3x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-60x60%403x.png) — binary asset, 1,674 bytes, PNG 180×180. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-76x76@1x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-76x76%401x.png) — binary asset, 762 bytes, PNG 76×76. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-76x76@2x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-76x76%402x.png) — binary asset, 1,226 bytes, PNG 152×152. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-83.5x83.5@2x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-83.5x83.5%402x.png) — binary asset, 1,418 bytes, PNG 167×167. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/LaunchImage.imageset/Contents.json](<ios/Runner/Assets.xcassets/LaunchImage.imageset/Contents.json.md>) — 23 lines
- [ios/Runner/Assets.xcassets/LaunchImage.imageset/LaunchImage.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/LaunchImage.imageset/LaunchImage.png) — binary asset, 68 bytes, PNG 1×1. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/LaunchImage.imageset/LaunchImage@2x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/LaunchImage.imageset/LaunchImage%402x.png) — binary asset, 68 bytes, PNG 1×1. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/LaunchImage.imageset/LaunchImage@3x.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/ios/Runner/Assets.xcassets/LaunchImage.imageset/LaunchImage%403x.png) — binary asset, 68 bytes, PNG 1×1. Replacing it changes the image used at this asset path; keep the platform size and format.
- [ios/Runner/Assets.xcassets/LaunchImage.imageset/README.md](<ios/Runner/Assets.xcassets/LaunchImage.imageset/README.md.md>) — 5 lines
- [ios/Runner/Base.lproj/LaunchScreen.storyboard](<ios/Runner/Base.lproj/LaunchScreen.storyboard.md>) — 37 lines
- [ios/Runner/Base.lproj/Main.storyboard](<ios/Runner/Base.lproj/Main.storyboard.md>) — 26 lines
- [ios/Runner/Info.plist](<ios/Runner/Info.plist.md>) — 79 lines
- [ios/Runner/Runner-Bridging-Header.h](<ios/Runner/Runner-Bridging-Header.h.md>) — 1 lines
- [ios/Runner/SceneDelegate.swift](<ios/Runner/SceneDelegate.swift.md>) — 6 lines
- [ios/RunnerTests/RunnerTests.swift](<ios/RunnerTests/RunnerTests.swift.md>) — 12 lines

## Flutter app

- [lib/app.dart](<lib/app.dart.md>) — 370 lines
- [lib/catalog.dart](<lib/catalog.dart.md>) — 403 lines
- [lib/commerce.dart](<lib/commerce.dart.md>) — 513 lines
- [lib/data.dart](<lib/data.dart.md>) — 216 lines
- [lib/main.dart](<lib/main.dart.md>) — 19 lines
- [lib/trips.dart](<lib/trips.dart.md>) — 1033 lines
- [lib/widgets.dart](<lib/widgets.dart.md>) — 253 lines

## Linux runner

- [linux/.gitignore](<linux/.gitignore.md>) — 1 lines
- [linux/CMakeLists.txt](<linux/CMakeLists.txt.md>) — 128 lines
- [linux/flutter/CMakeLists.txt](<linux/flutter/CMakeLists.txt.md>) — 88 lines
- [linux/flutter/generated_plugin_registrant.cc](<linux/flutter/generated_plugin_registrant.cc.md>) — 15 lines
- [linux/flutter/generated_plugin_registrant.h](<linux/flutter/generated_plugin_registrant.h.md>) — 15 lines
- [linux/flutter/generated_plugins.cmake](<linux/flutter/generated_plugins.cmake.md>) — 25 lines
- [linux/runner/CMakeLists.txt](<linux/runner/CMakeLists.txt.md>) — 26 lines
- [linux/runner/main.cc](<linux/runner/main.cc.md>) — 6 lines
- [linux/runner/my_application.cc](<linux/runner/my_application.cc.md>) — 148 lines
- [linux/runner/my_application.h](<linux/runner/my_application.h.md>) — 21 lines

## macOS runner

- [macos/.gitignore](<macos/.gitignore.md>) — 7 lines
- [macos/Flutter/Flutter-Debug.xcconfig](<macos/Flutter/Flutter-Debug.xcconfig.md>) — 1 lines
- [macos/Flutter/Flutter-Release.xcconfig](<macos/Flutter/Flutter-Release.xcconfig.md>) — 1 lines
- [macos/Flutter/GeneratedPluginRegistrant.swift](<macos/Flutter/GeneratedPluginRegistrant.swift.md>) — 18 lines
- [macos/Runner.xcodeproj/project.pbxproj](<macos/Runner.xcodeproj/project.pbxproj.md>) — 729 lines
- [macos/Runner.xcodeproj/project.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist](<macos/Runner.xcodeproj/project.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist.md>) — 8 lines
- [macos/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme](<macos/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme.md>) — 117 lines
- [macos/Runner.xcworkspace/contents.xcworkspacedata](<macos/Runner.xcworkspace/contents.xcworkspacedata.md>) — 7 lines
- [macos/Runner.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist](<macos/Runner.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist.md>) — 8 lines
- [macos/Runner/AppDelegate.swift](<macos/Runner/AppDelegate.swift.md>) — 13 lines
- [macos/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json](<macos/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json.md>) — 68 lines
- [macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_1024.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_1024.png) — binary asset, 102,994 bytes, PNG 1024×1024. Replacing it changes the image used at this asset path; keep the platform size and format.
- [macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_128.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_128.png) — binary asset, 5,680 bytes, PNG 128×128. Replacing it changes the image used at this asset path; keep the platform size and format.
- [macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_16.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_16.png) — binary asset, 520 bytes, PNG 16×16. Replacing it changes the image used at this asset path; keep the platform size and format.
- [macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_256.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_256.png) — binary asset, 14,142 bytes, PNG 256×256. Replacing it changes the image used at this asset path; keep the platform size and format.
- [macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_32.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_32.png) — binary asset, 1,066 bytes, PNG 32×32. Replacing it changes the image used at this asset path; keep the platform size and format.
- [macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_512.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_512.png) — binary asset, 36,406 bytes, PNG 512×512. Replacing it changes the image used at this asset path; keep the platform size and format.
- [macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_64.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_64.png) — binary asset, 2,218 bytes, PNG 64×64. Replacing it changes the image used at this asset path; keep the platform size and format.
- [macos/Runner/Base.lproj/MainMenu.xib](<macos/Runner/Base.lproj/MainMenu.xib.md>) — 343 lines
- [macos/Runner/Configs/AppInfo.xcconfig](<macos/Runner/Configs/AppInfo.xcconfig.md>) — 14 lines
- [macos/Runner/Configs/Debug.xcconfig](<macos/Runner/Configs/Debug.xcconfig.md>) — 2 lines
- [macos/Runner/Configs/Release.xcconfig](<macos/Runner/Configs/Release.xcconfig.md>) — 2 lines
- [macos/Runner/Configs/Warnings.xcconfig](<macos/Runner/Configs/Warnings.xcconfig.md>) — 13 lines
- [macos/Runner/DebugProfile.entitlements](<macos/Runner/DebugProfile.entitlements.md>) — 16 lines
- [macos/Runner/Info.plist](<macos/Runner/Info.plist.md>) — 32 lines
- [macos/Runner/MainFlutterWindow.swift](<macos/Runner/MainFlutterWindow.swift.md>) — 15 lines
- [macos/Runner/Release.entitlements](<macos/Runner/Release.entitlements.md>) — 12 lines
- [macos/RunnerTests/RunnerTests.swift](<macos/RunnerTests/RunnerTests.swift.md>) — 12 lines

## Tests

- [test/backend_smoke.py](<test/backend_smoke.py.md>) — 172 lines
- [test/widget_test.dart](<test/widget_test.dart.md>) — 126 lines

## Browser runner

- [web/favicon.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/web/favicon.png) — binary asset, 917 bytes, PNG 16×16. Replacing it changes the image used at this asset path; keep the platform size and format.
- [web/icons/Icon-192.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/web/icons/Icon-192.png) — binary asset, 5,292 bytes, PNG 192×192. Replacing it changes the image used at this asset path; keep the platform size and format.
- [web/icons/Icon-512.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/web/icons/Icon-512.png) — binary asset, 8,252 bytes, PNG 512×512. Replacing it changes the image used at this asset path; keep the platform size and format.
- [web/icons/Icon-maskable-192.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/web/icons/Icon-maskable-192.png) — binary asset, 5,594 bytes, PNG 192×192. Replacing it changes the image used at this asset path; keep the platform size and format.
- [web/icons/Icon-maskable-512.png](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/web/icons/Icon-maskable-512.png) — binary asset, 20,998 bytes, PNG 512×512. Replacing it changes the image used at this asset path; keep the platform size and format.
- [web/index.html](<web/index.html.md>) — 50 lines
- [web/manifest.json](<web/manifest.json.md>) — 35 lines

## Windows runner

- [windows/.gitignore](<windows/.gitignore.md>) — 17 lines
- [windows/CMakeLists.txt](<windows/CMakeLists.txt.md>) — 108 lines
- [windows/flutter/CMakeLists.txt](<windows/flutter/CMakeLists.txt.md>) — 109 lines
- [windows/flutter/generated_plugin_registrant.cc](<windows/flutter/generated_plugin_registrant.cc.md>) — 17 lines
- [windows/flutter/generated_plugin_registrant.h](<windows/flutter/generated_plugin_registrant.h.md>) — 15 lines
- [windows/flutter/generated_plugins.cmake](<windows/flutter/generated_plugins.cmake.md>) — 26 lines
- [windows/runner/CMakeLists.txt](<windows/runner/CMakeLists.txt.md>) — 40 lines
- [windows/runner/Runner.rc](<windows/runner/Runner.rc.md>) — 121 lines
- [windows/runner/flutter_window.cpp](<windows/runner/flutter_window.cpp.md>) — 71 lines
- [windows/runner/flutter_window.h](<windows/runner/flutter_window.h.md>) — 33 lines
- [windows/runner/main.cpp](<windows/runner/main.cpp.md>) — 43 lines
- [windows/runner/resource.h](<windows/runner/resource.h.md>) — 16 lines
- [windows/runner/resources/app_icon.ico](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/windows/runner/resources/app_icon.ico) — binary asset, 33,772 bytes. Windows icon resource; a replacement changes the launcher or window icon.
- [windows/runner/runner.exe.manifest](<windows/runner/runner.exe.manifest.md>) — 14 lines
- [windows/runner/utils.cpp](<windows/runner/utils.cpp.md>) — 69 lines
- [windows/runner/utils.h](<windows/runner/utils.h.md>) — 19 lines
- [windows/runner/win32_window.cpp](<windows/runner/win32_window.cpp.md>) — 288 lines
- [windows/runner/win32_window.h](<windows/runner/win32_window.h.md>) — 102 lines
