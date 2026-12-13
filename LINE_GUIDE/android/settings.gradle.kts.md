# android/settings.gradle.kts

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/android/settings.gradle.kts)

26 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | pluginManagement {
     | // Provides pluginManagement { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   2 |     val flutterSdkPath =
     | // Continues the surrounding declaration or expression near pluginManagement {. This value or token is interpreted with the adjacent lines.
   3 |         run {
     | // Continues the surrounding declaration or expression near val flutterSdkPath =. This value or token is interpreted with the adjacent lines.
   4 |             val properties = java.util.Properties()
     | // Continues the surrounding declaration or expression near run {. This value or token is interpreted with the adjacent lines.
   5 |             file("local.properties").inputStream().use { properties.load(it) }
     | // Calls or declares file with the shown arguments. Different inputs can change its result, selection or side effects.
   6 |             val flutterSdkPath = properties.getProperty("flutter.sdk")
     | // Continues the surrounding declaration or expression near file("local.properties").inputStream().use { properties.load(it) }. This value or token is interpreted with the adjacent lines.
   7 |             require(flutterSdkPath != null) { "flutter.sdk not set in local.properties" }
     | // Loads or exposes flutterSdkPath != null) { for this file. Moving the dependency requires updating this reference.
   8 |             flutterSdkPath
     | // Continues the surrounding declaration or expression near require(flutterSdkPath != null) { "flutter.sdk not set in local.properties" }. This value or token is interpreted with the adjacent lines.
   9 |         }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  10 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  11 |     includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")
     | // Calls or declares includeBuild with the shown arguments. Different inputs can change its result, selection or side effects.
  12 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  13 |     repositories {
     | // Provides repositories { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  14 |         google()
     | // Calls or declares google with the shown arguments. Different inputs can change its result, selection or side effects.
  15 |         mavenCentral()
     | // Calls or declares mavenCentral with the shown arguments. Different inputs can change its result, selection or side effects.
  16 |         gradlePluginPortal()
     | // Calls or declares gradlePluginPortal with the shown arguments. Different inputs can change its result, selection or side effects.
  17 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  18 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  19 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  20 | plugins {
     | // Provides plugins { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  21 |     id("dev.flutter.flutter-plugin-loader") version "1.0.0"
     | // Calls or declares id with the shown arguments. Different inputs can change its result, selection or side effects.
  22 |     id("com.android.application") version "9.1.0" apply false
     | // Calls or declares id with the shown arguments. Different inputs can change its result, selection or side effects.
  23 |     id("org.jetbrains.kotlin.android") version "2.4.0" apply false
     | // Calls or declares id with the shown arguments. Different inputs can change its result, selection or side effects.
  24 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  25 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  26 | include(":app")
     | // Calls or declares include with the shown arguments. Different inputs can change its result, selection or side effects.
````
