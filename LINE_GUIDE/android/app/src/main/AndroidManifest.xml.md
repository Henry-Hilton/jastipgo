# android/app/src/main/AndroidManifest.xml

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/android/app/src/main/AndroidManifest.xml)

53 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | <manifest xmlns:android="http://schemas.android.com/apk/res/android">
     | // Defines the manifest element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   2 |     <!-- Allows release APK requests to the PHP API. Removing this prevents network access. -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   3 |     <uses-permission android:name="android.permission.INTERNET" />
     | // Defines the uses-permission element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   4 |     <!-- Declares precise location access for GPS check-ins. Android still prompts the user at runtime. -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   5 |     <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
     | // Defines the uses-permission element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   6 |     <!-- Declares approximate location for users who decline precise access. -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   7 |     <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
     | // Defines the uses-permission element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   8 |     <!-- Sets the installed app name and icon. Asset names must exist in Android resources. -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   9 |     <application
     | // Defines the application element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  10 |         android:label="JasTipGo"
     | // Continues the surrounding declaration or expression near <application. This value or token is interpreted with the adjacent lines.
  11 |         android:name="${applicationName}"
     | // Continues the surrounding declaration or expression near android:label="JasTipGo". This value or token is interpreted with the adjacent lines.
  12 |         android:icon="@mipmap/ic_launcher">
     | // Continues the surrounding declaration or expression near android:name="${applicationName}". This value or token is interpreted with the adjacent lines.
  13 |         <!-- Registers the Flutter host activity. Changing its class name requires updating MainActivity. -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  14 |         <activity
     | // Defines the activity element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  15 |             android:name=".MainActivity"
     | // Continues the surrounding declaration or expression near <activity. This value or token is interpreted with the adjacent lines.
  16 |             android:exported="true"
     | // Continues the surrounding declaration or expression near android:name=".MainActivity". This value or token is interpreted with the adjacent lines.
  17 |             android:launchMode="singleTop"
     | // Continues the surrounding declaration or expression near android:exported="true". This value or token is interpreted with the adjacent lines.
  18 |             android:taskAffinity=""
     | // Continues the surrounding declaration or expression near android:launchMode="singleTop". This value or token is interpreted with the adjacent lines.
  19 |             android:theme="@style/LaunchTheme"
     | // Continues the surrounding declaration or expression near android:taskAffinity="". This value or token is interpreted with the adjacent lines.
  20 |             android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
     | // Continues the surrounding declaration or expression near android:theme="@style/LaunchTheme". This value or token is interpreted with the adjacent lines.
  21 |             android:hardwareAccelerated="true"
     | // Continues the surrounding declaration or expression near android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenS. This value or token is interpreted with the adjacent lines.
  22 |             android:windowSoftInputMode="adjustResize">
     | // Continues the surrounding declaration or expression near android:hardwareAccelerated="true". This value or token is interpreted with the adjacent lines.
  23 |             <!-- Specifies an Android theme to apply to this Activity as soon as
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  24 |                  the Android process has started. This theme is visible to the user
     | // Continues the surrounding declaration or expression near <!-- Specifies an Android theme to apply to this Activity as soon as. This value or token is interpreted with the adjacent lines.
  25 |                  while the Flutter UI initializes. After that, this theme continues
     | // Continues the surrounding declaration or expression near the Android process has started. This theme is visible to the user. This value or token is interpreted with the adjacent lines.
  26 |                  to determine the Window background behind the Flutter UI. -->
     | // Continues the surrounding declaration or expression near while the Flutter UI initializes. After that, this theme continues. This value or token is interpreted with the adjacent lines.
  27 |             <meta-data
     | // Defines the meta-data element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  28 |               android:name="io.flutter.embedding.android.NormalTheme"
     | // Continues the surrounding declaration or expression near <meta-data. This value or token is interpreted with the adjacent lines.
  29 |               android:resource="@style/NormalTheme"
     | // Continues the surrounding declaration or expression near android:name="io.flutter.embedding.android.NormalTheme". This value or token is interpreted with the adjacent lines.
  30 |               />
     | // Continues the surrounding declaration or expression near android:resource="@style/NormalTheme". This value or token is interpreted with the adjacent lines.
  31 |             <intent-filter>
     | // Defines the intent-filter element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  32 |                 <action android:name="android.intent.action.MAIN"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  33 |                 <category android:name="android.intent.category.LAUNCHER"/>
     | // Defines the category element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  34 |             </intent-filter>
     | // Closes the intent-filter element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  35 |         </activity>
     | // Closes the activity element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  36 |         <!-- Don't delete the meta-data below.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  37 |              This is used by the Flutter tool to generate GeneratedPluginRegistrant.java -->
     | // Continues the surrounding declaration or expression near <!-- Don't delete the meta-data below.. This value or token is interpreted with the adjacent lines.
  38 |         <meta-data
     | // Defines the meta-data element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  39 |             android:name="flutterEmbedding"
     | // Continues the surrounding declaration or expression near <meta-data. This value or token is interpreted with the adjacent lines.
  40 |             android:value="2" />
     | // Continues the surrounding declaration or expression near android:name="flutterEmbedding". This value or token is interpreted with the adjacent lines.
  41 |     </application>
     | // Closes the application element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  42 |     <!-- Required to query activities that can process text, see:
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  43 |          https://developer.android.com/training/package-visibility and
     | // Continues the surrounding declaration or expression near <!-- Required to query activities that can process text, see:. This value or token is interpreted with the adjacent lines.
  44 |          https://developer.android.com/reference/android/content/Intent#ACTION_PROCESS_TEXT.
     | // Continues the surrounding declaration or expression near https://developer.android.com/training/package-visibility and. This value or token is interpreted with the adjacent lines.
  45 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  46 |          In particular, this is used by the Flutter engine in io.flutter.plugin.text.ProcessTextPlugin. -->
     | // Provides In particular, this is used by the Flutter engine in io.flutter.plugin.text.ProcessTextPlugin. --> to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  47 |     <queries>
     | // Defines the queries element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  48 |         <intent>
     | // Defines the intent element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  49 |             <action android:name="android.intent.action.PROCESS_TEXT"/>
     | // Defines the action element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  50 |             <data android:mimeType="text/plain"/>
     | // Defines the data element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  51 |         </intent>
     | // Closes the intent element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  52 |     </queries>
     | // Closes the queries element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  53 | </manifest>
     | // Closes the manifest element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
````
