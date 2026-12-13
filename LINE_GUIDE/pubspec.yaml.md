# pubspec.yaml

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/pubspec.yaml)

111 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | # Names the Dart package. Changing it requires updating package imports.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   2 | name: jastipgo
     | // Passes or defines name with jastipgo. The receiving widget, build tool or configuration reader uses that setting.
   3 | description: "JasTipGo - aplikasi jastip dengan open trip, saldo, dan GPS check-in."
     | // Passes or defines description with "JasTipGo - aplikasi jastip dengan open trip, saldo, dan GPS check-in.". The receiving widget, build tool or configuration reader uses that setting.
   4 | # The following line prevents the package from being accidentally published to
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   5 | # pub.dev using `flutter pub publish`. This is preferred for private packages.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   6 | publish_to: 'none' # Remove this line if you wish to publish to pub.dev
     | // Passes or defines publish_to with 'none' # Remove this line if you wish to publish to pub.dev. The receiving widget, build tool or configuration reader uses that setting.
   7 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   8 | # The following defines the version and build number for your application.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   9 | # A version number is three numbers separated by dots, like 1.2.43
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  10 | # followed by an optional build number separated by a +.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  11 | # Both the version and the builder number may be overridden in flutter
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  12 | # build by specifying --build-name and --build-number, respectively.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  13 | # In Android, build-name is used as versionName while build-number used as versionCode.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  14 | # Read more about Android versioning at https://developer.android.com/studio/publish/versioning
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  15 | # In iOS, build-name is used as CFBundleShortVersionString while build-number is used as CFBundleVersion.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  16 | # Read more about iOS versioning at
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  17 | # https://developer.apple.com/library/archive/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  18 | # In Windows, build-name is used as the major, minor, and patch parts
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  19 | # of the product and file versions while build-number is used as the build suffix.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  20 | # Sets the displayed app version and build number.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  21 | version: 1.0.0+1
     | // version identifies the release; dependency versions affect the code or SDKs that can be used.
  22 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  23 | environment:
     | // Passes or defines environment with the nested values below. The receiving widget, build tool or configuration reader uses that setting.
  24 |   # Sets the Dart language/toolchain constraint for dependency resolution.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  25 |   sdk: ^3.13.4
     | // Passes or defines sdk with ^3.13.4. The receiving widget, build tool or configuration reader uses that setting.
  26 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  27 | # Dependencies specify other packages that your package needs in order to work.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  28 | # To automatically upgrade your package dependencies to the latest versions
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  29 | # consider running `flutter pub upgrade --major-versions`. Alternatively,
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  30 | # dependencies can be manually updated by changing the version numbers below to
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  31 | # the latest version available on pub.dev. To see which dependencies have newer
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  32 | # versions available, run `flutter pub outdated`.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  33 | dependencies:
     | // Passes or defines dependencies with the nested values below. The receiving widget, build tool or configuration reader uses that setting.
  34 |   flutter:
     | // Passes or defines flutter with the nested values below. The receiving widget, build tool or configuration reader uses that setting.
  35 |     # Sets the Dart language/toolchain constraint for dependency resolution.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  36 |     sdk: flutter
     | // Passes or defines sdk with flutter. The receiving widget, build tool or configuration reader uses that setting.
  37 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  38 |   # The following adds the Cupertino Icons font to your application.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  39 |   # Use with the CupertinoIcons class for iOS style icons.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  40 |   http: ^1.6.0
     | // Passes or defines http with ^1.6.0. The receiving widget, build tool or configuration reader uses that setting.
  41 |   # Persists login and role across launches. Upgrades can affect storage or supported platforms.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  42 |   shared_preferences: ^2.5.6
     | // Passes or defines shared_preferences with ^2.5.6. The receiving widget, build tool or configuration reader uses that setting.
  43 |   # Provides platform camera and gallery APIs. Changing versions can change permission requirements.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  44 |   image_picker: ^1.2.4
     | // Passes or defines image_picker with ^1.2.4. The receiving widget, build tool or configuration reader uses that setting.
  45 |   # Provides foreground location and permission APIs. Removing it breaks GPS check-in.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  46 |   geolocator: ^14.1.2
     | // Passes or defines geolocator with ^14.1.2. The receiving widget, build tool or configuration reader uses that setting.
  47 |   # Renders check-in markers and map tiles. Version changes can require updating map options.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  48 |   flutter_map: ^8.3.2
     | // Passes or defines flutter_map with ^8.3.2. The receiving widget, build tool or configuration reader uses that setting.
  49 |   latlong2: ^0.10.1
     | // Passes or defines latlong2 with ^0.10.1. The receiving widget, build tool or configuration reader uses that setting.
  50 |   intl: ^0.20.3
     | // Passes or defines intl with ^0.20.3. The receiving widget, build tool or configuration reader uses that setting.
  51 |   cupertino_icons: 1.0.8
     | // Passes or defines cupertino_icons with 1.0.8. The receiving widget, build tool or configuration reader uses that setting.
  52 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  53 | dev_dependencies:
     | // Passes or defines dev_dependencies with the nested values below. The receiving widget, build tool or configuration reader uses that setting.
  54 |   flutter_test:
     | // Passes or defines flutter_test with the nested values below. The receiving widget, build tool or configuration reader uses that setting.
  55 |     # Sets the Dart language/toolchain constraint for dependency resolution.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  56 |     sdk: flutter
     | // Passes or defines sdk with flutter. The receiving widget, build tool or configuration reader uses that setting.
  57 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  58 |   # The "flutter_lints" package below contains a set of recommended lints to
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  59 |   # encourage good coding practices. The lint set provided by the package is
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  60 |   # activated in the `analysis_options.yaml` file located at the root of your
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  61 |   # package. See that file for information about deactivating specific lint
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  62 |   # rules and activating additional ones.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  63 |   flutter_lints: ^6.0.0
     | // Passes or defines flutter_lints with ^6.0.0. The receiving widget, build tool or configuration reader uses that setting.
  64 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  65 | # For information on the generic Dart part of this file, see the
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  66 | # following page: https://dart.dev/tools/pub/pubspec
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  67 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  68 | # The following section is specific to Flutter packages.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  69 | flutter:
     | // Passes or defines flutter with the nested values below. The receiving widget, build tool or configuration reader uses that setting.
  70 |   assets:
     | // Passes or defines assets with the nested values below. The receiving widget, build tool or configuration reader uses that setting.
  71 |     - assets/fonts/OFL.txt
     | // Continues the surrounding declaration or expression near assets:. This value or token is interpreted with the adjacent lines.
  72 |   fonts:
     | // Passes or defines fonts with the nested values below. The receiving widget, build tool or configuration reader uses that setting.
  73 |     - family: DM Sans
     | // Continues the surrounding declaration or expression near fonts:. This value or token is interpreted with the adjacent lines.
  74 |       fonts:
     | // Passes or defines fonts with the nested values below. The receiving widget, build tool or configuration reader uses that setting.
  75 |         - asset: assets/fonts/DMSans.ttf
     | // Continues the surrounding declaration or expression near fonts:. This value or token is interpreted with the adjacent lines.
  76 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  77 |   # The following line ensures that the Material Icons font is
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  78 |   # included with your application, so that you can use the icons in
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  79 |   # the material Icons class.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  80 |   uses-material-design: true
     | // Passes or defines uses-material-design with true. The receiving widget, build tool or configuration reader uses that setting.
  81 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  82 |   # To add assets to your application, add an assets section, like this:
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  83 |   # assets:
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  84 |   #   - images/a_dot_burr.jpeg
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  85 |   #   - images/a_dot_ham.jpeg
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  86 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  87 |   # An image asset can refer to one or more resolution-specific "variants", see
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  88 |   # https://flutter.dev/to/resolution-aware-images
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  89 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  90 |   # For details regarding adding assets from package dependencies, see
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  91 |   # https://flutter.dev/to/asset-from-package
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  92 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  93 |   # To add custom fonts to your application, add a fonts section here,
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  94 |   # in this "flutter" section. Each entry in this list should have a
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  95 |   # "family" key with the font family name, and a "fonts" key with a
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  96 |   # list giving the asset and other descriptors for the font. For
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  97 |   # example:
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  98 |   # fonts:
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  99 |   #   - family: Schyler
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 100 |   #     fonts:
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 101 |   #       - asset: fonts/Schyler-Regular.ttf
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 102 |   #       - asset: fonts/Schyler-Italic.ttf
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 103 |   #         style: italic
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 104 |   #   - family: Trajan Pro
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 105 |   #     fonts:
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 106 |   #       - asset: fonts/TrajanPro.ttf
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 107 |   #       - asset: fonts/TrajanPro_Bold.ttf
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 108 |   #         weight: 700
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 109 |   #
     | // Continues the surrounding declaration or expression near #         weight: 700. This value or token is interpreted with the adjacent lines.
 110 |   # For details regarding fonts from package dependencies,
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 111 |   # see https://flutter.dev/to/font-from-package
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
````
