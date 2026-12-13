# android/app/build.gradle.kts

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/android/app/build.gradle.kts)

55 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | plugins {
     | // Provides plugins { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   2 |     id("com.android.application")
     | // Calls or declares id with the shown arguments. Different inputs can change its result, selection or side effects.
   3 |     // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   4 |     id("dev.flutter.flutter-gradle-plugin")
     | // Calls or declares id with the shown arguments. Different inputs can change its result, selection or side effects.
   5 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
   6 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   7 | android {
     | // Provides android { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   8 |     namespace = "com.example.jastipgo"
     | // Updates namespace using "com.example.jastipgo". Later reads see this changed value.
   9 |     // Selects Android APIs available at build time. Changing it may require a different installed SDK.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  10 |     compileSdk = flutter.compileSdkVersion
     | // compileSdk sets the Android API used to compile the app.
  11 |     // Uses Flutter's required native toolchain version for plugin builds.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  12 |     ndkVersion = flutter.ndkVersion
     | // Updates ndkVersion using flutter.ndkVersion. Later reads see this changed value.
  13 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  14 |     compileOptions {
     | // Provides compileOptions { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  15 |         sourceCompatibility = JavaVersion.VERSION_17
     | // Updates sourceCompatibility using JavaVersion.VERSION_17. Later reads see this changed value.
  16 |         targetCompatibility = JavaVersion.VERSION_17
     | // Updates targetCompatibility using JavaVersion.VERSION_17. Later reads see this changed value.
  17 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  18 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  19 |     defaultConfig {
     | // Provides defaultConfig { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  20 |         // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  21 |         // Identifies the installed Android app. Changing it generally installs a separate app with separate data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  22 |         applicationId = "com.example.jastipgo"
     | // applicationId identifies the Android install and app storage.
  23 |         // You can update the following values to match your application needs.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  24 |         // For more information, see: https://flutter.dev/to/review-gradle-config.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  25 |         // Sets the oldest Android API level allowed to install the app.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  26 |         minSdk = flutter.minSdkVersion
     | // minSdk sets the oldest Android version that can install the APK.
  27 |         // Chooses Android behavior rules the app targets.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  28 |         targetSdk = flutter.targetSdkVersion
     | // targetSdk selects the Android compatibility rules the app targets.
  29 |         // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  30 |         // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  31 |         // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  32 |         // flag during build.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  33 |         versionCode = flutter.versionCode
     | // Updates versionCode using flutter.versionCode. Later reads see this changed value.
  34 |         versionName = flutter.versionName
     | // Updates versionName using flutter.versionName. Later reads see this changed value.
  35 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  36 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  37 |     buildTypes {
     | // Provides buildTypes { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  38 |         release {
     | // Continues the surrounding declaration or expression near buildTypes {. This value or token is interpreted with the adjacent lines.
  39 |             // TODO: Add your own signing config for the release build.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  40 |             // Signing with the debug keys for now, so `flutter run --release` works.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  41 |             // Uses demo signing. A different signing key affects installation over existing builds.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  42 |             signingConfig = signingConfigs.getByName("debug")
     | // Updates signingConfig using signingConfigs.getByName("debug"). Later reads see this changed value.
  43 |         }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  44 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  45 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  46 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  47 | kotlin {
     | // Provides kotlin { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  48 |     compilerOptions {
     | // Continues the surrounding declaration or expression near kotlin {. This value or token is interpreted with the adjacent lines.
  49 |         jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
     | // Updates jvmTarget using org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17. Later reads see this changed value.
  50 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  51 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  52 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  53 | flutter {
     | // Provides flutter { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  54 |     source = "../.."
     | // Updates source using "../..". Later reads see this changed value.
  55 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
