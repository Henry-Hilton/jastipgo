# macos/Runner.xcodeproj/project.pbxproj

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/macos/Runner.xcodeproj/project.pbxproj)

729 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | // !$*UTF8*$!
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   2 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
   3 | 	archiveVersion = 1;
     | // Sets the build or server directive archiveVersion. Changing it affects the owning tool’s configuration.
   4 | 	classes = {
     | // Sets the build or server directive classes. Changing it affects the owning tool’s configuration.
   5 | 	};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
   6 | 	objectVersion = 54;
     | // Sets the build or server directive objectVersion. Changing it affects the owning tool’s configuration.
   7 | 	objects = {
     | // Sets the build or server directive objects. Changing it affects the owning tool’s configuration.
   8 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   9 | /* Begin PBXAggregateTarget section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  10 | 		33CC111A2044C6BA0003C045 /* Flutter Assemble */ = {
     | // Sets the build or server directive 33CC111A2044C6BA0003C045 /* Flutter Assemble */. Changing it affects the owning tool’s configuration.
  11 | 			isa = PBXAggregateTarget;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
  12 | 			buildConfigurationList = 33CC111B2044C6BA0003C045 /* Build configuration list for PBXAggregateTarget "Flutter Assemble" */;
     | // Sets the build or server directive buildConfigurationList. Changing it affects the owning tool’s configuration.
  13 | 			buildPhases = (
     | // Sets the build or server directive buildPhases. Changing it affects the owning tool’s configuration.
  14 | 				33CC111E2044C6BF0003C045 /* ShellScript */,
     | // Sets the build or server directive 33CC111E2044C6BF0003C045 /* ShellScript */,. Changing it affects the owning tool’s configuration.
  15 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  16 | 			dependencies = (
     | // Sets the build or server directive dependencies. Changing it affects the owning tool’s configuration.
  17 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  18 | 			name = "Flutter Assemble";
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
  19 | 			productName = FLX;
     | // Sets the build or server directive productName. Changing it affects the owning tool’s configuration.
  20 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  21 | /* End PBXAggregateTarget section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  22 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  23 | /* Begin PBXBuildFile section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  24 | 		331C80D8294CF71000263BE5 /* RunnerTests.swift in Sources */ = {isa = PBXBuildFile; fileRef = 331C80D7294CF71000263BE5 /* RunnerTests.swift */; };
     | // Sets the build or server directive 331C80D8294CF71000263BE5 /* RunnerTests.swift in Sources */. Changing it affects the owning tool’s configuration.
  25 | 		335BBD1B22A9A15E00E9071D /* GeneratedPluginRegistrant.swift in Sources */ = {isa = PBXBuildFile; fileRef = 335BBD1A22A9A15E00E9071D /* GeneratedPluginRegistrant.swift */; };
     | // Sets the build or server directive 335BBD1B22A9A15E00E9071D /* GeneratedPluginRegistrant.swift in Sources */. Changing it affects the owning tool’s configuration.
  26 | 		33CC10F12044A3C60003C045 /* AppDelegate.swift in Sources */ = {isa = PBXBuildFile; fileRef = 33CC10F02044A3C60003C045 /* AppDelegate.swift */; };
     | // Sets the build or server directive 33CC10F12044A3C60003C045 /* AppDelegate.swift in Sources */. Changing it affects the owning tool’s configuration.
  27 | 		33CC10F32044A3C60003C045 /* Assets.xcassets in Resources */ = {isa = PBXBuildFile; fileRef = 33CC10F22044A3C60003C045 /* Assets.xcassets */; };
     | // Sets the build or server directive 33CC10F32044A3C60003C045 /* Assets.xcassets in Resources */. Changing it affects the owning tool’s configuration.
  28 | 		33CC10F62044A3C60003C045 /* MainMenu.xib in Resources */ = {isa = PBXBuildFile; fileRef = 33CC10F42044A3C60003C045 /* MainMenu.xib */; };
     | // Sets the build or server directive 33CC10F62044A3C60003C045 /* MainMenu.xib in Resources */. Changing it affects the owning tool’s configuration.
  29 | 		33CC11132044BFA00003C045 /* MainFlutterWindow.swift in Sources */ = {isa = PBXBuildFile; fileRef = 33CC11122044BFA00003C045 /* MainFlutterWindow.swift */; };
     | // Sets the build or server directive 33CC11132044BFA00003C045 /* MainFlutterWindow.swift in Sources */. Changing it affects the owning tool’s configuration.
  30 | 		78A318202AECB46A00862997 /* FlutterGeneratedPluginSwiftPackage in Frameworks */ = {isa = PBXBuildFile; productRef = 78A3181F2AECB46A00862997 /* FlutterGeneratedPluginSwiftPackage */; };
     | // Sets the build or server directive 78A318202AECB46A00862997 /* FlutterGeneratedPluginSwiftPackage in Frameworks */. Changing it affects the owning tool’s configuration.
  31 | /* End PBXBuildFile section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  32 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  33 | /* Begin PBXContainerItemProxy section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  34 | 		331C80D9294CF71000263BE5 /* PBXContainerItemProxy */ = {
     | // Sets the build or server directive 331C80D9294CF71000263BE5 /* PBXContainerItemProxy */. Changing it affects the owning tool’s configuration.
  35 | 			isa = PBXContainerItemProxy;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
  36 | 			containerPortal = 33CC10E52044A3C60003C045 /* Project object */;
     | // Sets the build or server directive containerPortal. Changing it affects the owning tool’s configuration.
  37 | 			proxyType = 1;
     | // Sets the build or server directive proxyType. Changing it affects the owning tool’s configuration.
  38 | 			remoteGlobalIDString = 33CC10EC2044A3C60003C045;
     | // Sets the build or server directive remoteGlobalIDString. Changing it affects the owning tool’s configuration.
  39 | 			remoteInfo = Runner;
     | // Sets the build or server directive remoteInfo. Changing it affects the owning tool’s configuration.
  40 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  41 | 		33CC111F2044C79F0003C045 /* PBXContainerItemProxy */ = {
     | // Sets the build or server directive 33CC111F2044C79F0003C045 /* PBXContainerItemProxy */. Changing it affects the owning tool’s configuration.
  42 | 			isa = PBXContainerItemProxy;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
  43 | 			containerPortal = 33CC10E52044A3C60003C045 /* Project object */;
     | // Sets the build or server directive containerPortal. Changing it affects the owning tool’s configuration.
  44 | 			proxyType = 1;
     | // Sets the build or server directive proxyType. Changing it affects the owning tool’s configuration.
  45 | 			remoteGlobalIDString = 33CC111A2044C6BA0003C045;
     | // Sets the build or server directive remoteGlobalIDString. Changing it affects the owning tool’s configuration.
  46 | 			remoteInfo = FLX;
     | // Sets the build or server directive remoteInfo. Changing it affects the owning tool’s configuration.
  47 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  48 | /* End PBXContainerItemProxy section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  49 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  50 | /* Begin PBXCopyFilesBuildPhase section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  51 | 		33CC110E2044A8840003C045 /* Bundle Framework */ = {
     | // Sets the build or server directive 33CC110E2044A8840003C045 /* Bundle Framework */. Changing it affects the owning tool’s configuration.
  52 | 			isa = PBXCopyFilesBuildPhase;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
  53 | 			buildActionMask = 2147483647;
     | // Sets the build or server directive buildActionMask. Changing it affects the owning tool’s configuration.
  54 | 			dstPath = "";
     | // Sets the build or server directive dstPath. Changing it affects the owning tool’s configuration.
  55 | 			dstSubfolderSpec = 10;
     | // Sets the build or server directive dstSubfolderSpec. Changing it affects the owning tool’s configuration.
  56 | 			files = (
     | // Sets the build or server directive files. Changing it affects the owning tool’s configuration.
  57 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  58 | 			name = "Bundle Framework";
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
  59 | 			runOnlyForDeploymentPostprocessing = 0;
     | // Sets the build or server directive runOnlyForDeploymentPostprocessing. Changing it affects the owning tool’s configuration.
  60 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  61 | /* End PBXCopyFilesBuildPhase section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  62 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  63 | /* Begin PBXFileReference section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  64 | 		331C80D5294CF71000263BE5 /* RunnerTests.xctest */ = {isa = PBXFileReference; explicitFileType = wrapper.cfbundle; includeInIndex = 0; path = RunnerTests.xctest; sourceTree = BUILT_PRODUCTS_DIR; };
     | // Sets the build or server directive 331C80D5294CF71000263BE5 /* RunnerTests.xctest */. Changing it affects the owning tool’s configuration.
  65 | 		331C80D7294CF71000263BE5 /* RunnerTests.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = RunnerTests.swift; sourceTree = "<group>"; };
     | // Sets the build or server directive 331C80D7294CF71000263BE5 /* RunnerTests.swift */. Changing it affects the owning tool’s configuration.
  66 | 		333000ED22D3DE5D00554162 /* Warnings.xcconfig */ = {isa = PBXFileReference; lastKnownFileType = text.xcconfig; path = Warnings.xcconfig; sourceTree = "<group>"; };
     | // Sets the build or server directive 333000ED22D3DE5D00554162 /* Warnings.xcconfig */. Changing it affects the owning tool’s configuration.
  67 | 		335BBD1A22A9A15E00E9071D /* GeneratedPluginRegistrant.swift */ = {isa = PBXFileReference; fileEncoding = 4; lastKnownFileType = sourcecode.swift; path = GeneratedPluginRegistrant.swift; sourceTree = "<group>"; };
     | // Sets the build or server directive 335BBD1A22A9A15E00E9071D /* GeneratedPluginRegistrant.swift */. Changing it affects the owning tool’s configuration.
  68 | 		33CC10ED2044A3C60003C045 /* jastipgo.app */ = {isa = PBXFileReference; explicitFileType = wrapper.application; includeInIndex = 0; path = "jastipgo.app"; sourceTree = BUILT_PRODUCTS_DIR; };
     | // Sets the build or server directive 33CC10ED2044A3C60003C045 /* jastipgo.app */. Changing it affects the owning tool’s configuration.
  69 | 		33CC10F02044A3C60003C045 /* AppDelegate.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = AppDelegate.swift; sourceTree = "<group>"; };
     | // Sets the build or server directive 33CC10F02044A3C60003C045 /* AppDelegate.swift */. Changing it affects the owning tool’s configuration.
  70 | 		33CC10F22044A3C60003C045 /* Assets.xcassets */ = {isa = PBXFileReference; lastKnownFileType = folder.assetcatalog; name = Assets.xcassets; path = Runner/Assets.xcassets; sourceTree = "<group>"; };
     | // Sets the build or server directive 33CC10F22044A3C60003C045 /* Assets.xcassets */. Changing it affects the owning tool’s configuration.
  71 | 		33CC10F52044A3C60003C045 /* Base */ = {isa = PBXFileReference; lastKnownFileType = file.xib; name = Base; path = Base.lproj/MainMenu.xib; sourceTree = "<group>"; };
     | // Sets the build or server directive 33CC10F52044A3C60003C045 /* Base */. Changing it affects the owning tool’s configuration.
  72 | 		33CC10F72044A3C60003C045 /* Info.plist */ = {isa = PBXFileReference; lastKnownFileType = text.plist.xml; name = Info.plist; path = Runner/Info.plist; sourceTree = "<group>"; };
     | // Sets the build or server directive 33CC10F72044A3C60003C045 /* Info.plist */. Changing it affects the owning tool’s configuration.
  73 | 		33CC11122044BFA00003C045 /* MainFlutterWindow.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = MainFlutterWindow.swift; sourceTree = "<group>"; };
     | // Sets the build or server directive 33CC11122044BFA00003C045 /* MainFlutterWindow.swift */. Changing it affects the owning tool’s configuration.
  74 | 		33CEB47222A05771004F2AC0 /* Flutter-Debug.xcconfig */ = {isa = PBXFileReference; lastKnownFileType = text.xcconfig; path = "Flutter-Debug.xcconfig"; sourceTree = "<group>"; };
     | // Sets the build or server directive 33CEB47222A05771004F2AC0 /* Flutter-Debug.xcconfig */. Changing it affects the owning tool’s configuration.
  75 | 		33CEB47422A05771004F2AC0 /* Flutter-Release.xcconfig */ = {isa = PBXFileReference; lastKnownFileType = text.xcconfig; path = "Flutter-Release.xcconfig"; sourceTree = "<group>"; };
     | // Sets the build or server directive 33CEB47422A05771004F2AC0 /* Flutter-Release.xcconfig */. Changing it affects the owning tool’s configuration.
  76 | 		33CEB47722A0578A004F2AC0 /* Flutter-Generated.xcconfig */ = {isa = PBXFileReference; lastKnownFileType = text.xcconfig; name = "Flutter-Generated.xcconfig"; path = "ephemeral/Flutter-Generated.xcconfig"; sourceTree = "<group>"; };
     | // Sets the build or server directive 33CEB47722A0578A004F2AC0 /* Flutter-Generated.xcconfig */. Changing it affects the owning tool’s configuration.
  77 | 		33E51913231747F40026EE4D /* DebugProfile.entitlements */ = {isa = PBXFileReference; lastKnownFileType = text.plist.entitlements; path = DebugProfile.entitlements; sourceTree = "<group>"; };
     | // Sets the build or server directive 33E51913231747F40026EE4D /* DebugProfile.entitlements */. Changing it affects the owning tool’s configuration.
  78 | 		33E51914231749380026EE4D /* Release.entitlements */ = {isa = PBXFileReference; fileEncoding = 4; lastKnownFileType = text.plist.entitlements; path = Release.entitlements; sourceTree = "<group>"; };
     | // Sets the build or server directive 33E51914231749380026EE4D /* Release.entitlements */. Changing it affects the owning tool’s configuration.
  79 | 		33E5194F232828860026EE4D /* AppInfo.xcconfig */ = {isa = PBXFileReference; lastKnownFileType = text.xcconfig; path = AppInfo.xcconfig; sourceTree = "<group>"; };
     | // Sets the build or server directive 33E5194F232828860026EE4D /* AppInfo.xcconfig */. Changing it affects the owning tool’s configuration.
  80 | 		78E0A7A72DC9AD7400C4905E /* FlutterGeneratedPluginSwiftPackage */ = {isa = PBXFileReference; lastKnownFileType = wrapper; name = FlutterGeneratedPluginSwiftPackage; path = ephemeral/Packages/FlutterGeneratedPluginSwiftPackage; sourceTree = "<group>"; };
     | // Sets the build or server directive 78E0A7A72DC9AD7400C4905E /* FlutterGeneratedPluginSwiftPackage */. Changing it affects the owning tool’s configuration.
  81 | 		7AFA3C8E1D35360C0083082E /* Release.xcconfig */ = {isa = PBXFileReference; lastKnownFileType = text.xcconfig; path = Release.xcconfig; sourceTree = "<group>"; };
     | // Sets the build or server directive 7AFA3C8E1D35360C0083082E /* Release.xcconfig */. Changing it affects the owning tool’s configuration.
  82 | 		9740EEB21CF90195004384FC /* Debug.xcconfig */ = {isa = PBXFileReference; fileEncoding = 4; lastKnownFileType = text.xcconfig; path = Debug.xcconfig; sourceTree = "<group>"; };
     | // Sets the build or server directive 9740EEB21CF90195004384FC /* Debug.xcconfig */. Changing it affects the owning tool’s configuration.
  83 | /* End PBXFileReference section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  84 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  85 | /* Begin PBXFrameworksBuildPhase section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  86 | 		331C80D2294CF70F00263BE5 /* Frameworks */ = {
     | // Sets the build or server directive 331C80D2294CF70F00263BE5 /* Frameworks */. Changing it affects the owning tool’s configuration.
  87 | 			isa = PBXFrameworksBuildPhase;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
  88 | 			buildActionMask = 2147483647;
     | // Sets the build or server directive buildActionMask. Changing it affects the owning tool’s configuration.
  89 | 			files = (
     | // Sets the build or server directive files. Changing it affects the owning tool’s configuration.
  90 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  91 | 			runOnlyForDeploymentPostprocessing = 0;
     | // Sets the build or server directive runOnlyForDeploymentPostprocessing. Changing it affects the owning tool’s configuration.
  92 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  93 | 		33CC10EA2044A3C60003C045 /* Frameworks */ = {
     | // Sets the build or server directive 33CC10EA2044A3C60003C045 /* Frameworks */. Changing it affects the owning tool’s configuration.
  94 | 			isa = PBXFrameworksBuildPhase;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
  95 | 			buildActionMask = 2147483647;
     | // Sets the build or server directive buildActionMask. Changing it affects the owning tool’s configuration.
  96 | 			files = (
     | // Sets the build or server directive files. Changing it affects the owning tool’s configuration.
  97 | 				78A318202AECB46A00862997 /* FlutterGeneratedPluginSwiftPackage in Frameworks */,
     | // Sets the build or server directive 78A318202AECB46A00862997 /* FlutterGeneratedPluginSwiftPackage in Frameworks */,. Changing it affects the owning tool’s configuration.
  98 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  99 | 			runOnlyForDeploymentPostprocessing = 0;
     | // Sets the build or server directive runOnlyForDeploymentPostprocessing. Changing it affects the owning tool’s configuration.
 100 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 101 | /* End PBXFrameworksBuildPhase section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 102 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 103 | /* Begin PBXGroup section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 104 | 		331C80D6294CF71000263BE5 /* RunnerTests */ = {
     | // Sets the build or server directive 331C80D6294CF71000263BE5 /* RunnerTests */. Changing it affects the owning tool’s configuration.
 105 | 			isa = PBXGroup;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 106 | 			children = (
     | // Sets the build or server directive children. Changing it affects the owning tool’s configuration.
 107 | 				331C80D7294CF71000263BE5 /* RunnerTests.swift */,
     | // Sets the build or server directive 331C80D7294CF71000263BE5 /* RunnerTests.swift */,. Changing it affects the owning tool’s configuration.
 108 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 109 | 			path = RunnerTests;
     | // Sets the build or server directive path. Changing it affects the owning tool’s configuration.
 110 | 			sourceTree = "<group>";
     | // Sets the build or server directive sourceTree. Changing it affects the owning tool’s configuration.
 111 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 112 | 		33BA886A226E78AF003329D5 /* Configs */ = {
     | // Sets the build or server directive 33BA886A226E78AF003329D5 /* Configs */. Changing it affects the owning tool’s configuration.
 113 | 			isa = PBXGroup;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 114 | 			children = (
     | // Sets the build or server directive children. Changing it affects the owning tool’s configuration.
 115 | 				33E5194F232828860026EE4D /* AppInfo.xcconfig */,
     | // Sets the build or server directive 33E5194F232828860026EE4D /* AppInfo.xcconfig */,. Changing it affects the owning tool’s configuration.
 116 | 				9740EEB21CF90195004384FC /* Debug.xcconfig */,
     | // Sets the build or server directive 9740EEB21CF90195004384FC /* Debug.xcconfig */,. Changing it affects the owning tool’s configuration.
 117 | 				7AFA3C8E1D35360C0083082E /* Release.xcconfig */,
     | // Sets the build or server directive 7AFA3C8E1D35360C0083082E /* Release.xcconfig */,. Changing it affects the owning tool’s configuration.
 118 | 				333000ED22D3DE5D00554162 /* Warnings.xcconfig */,
     | // Sets the build or server directive 333000ED22D3DE5D00554162 /* Warnings.xcconfig */,. Changing it affects the owning tool’s configuration.
 119 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 120 | 			path = Configs;
     | // Sets the build or server directive path. Changing it affects the owning tool’s configuration.
 121 | 			sourceTree = "<group>";
     | // Sets the build or server directive sourceTree. Changing it affects the owning tool’s configuration.
 122 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 123 | 		33CC10E42044A3C60003C045 = {
     | // Sets the build or server directive 33CC10E42044A3C60003C045. Changing it affects the owning tool’s configuration.
 124 | 			isa = PBXGroup;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 125 | 			children = (
     | // Sets the build or server directive children. Changing it affects the owning tool’s configuration.
 126 | 				33FAB671232836740065AC1E /* Runner */,
     | // Sets the build or server directive 33FAB671232836740065AC1E /* Runner */,. Changing it affects the owning tool’s configuration.
 127 | 				33CEB47122A05771004F2AC0 /* Flutter */,
     | // Sets the build or server directive 33CEB47122A05771004F2AC0 /* Flutter */,. Changing it affects the owning tool’s configuration.
 128 | 				331C80D6294CF71000263BE5 /* RunnerTests */,
     | // Sets the build or server directive 331C80D6294CF71000263BE5 /* RunnerTests */,. Changing it affects the owning tool’s configuration.
 129 | 				33CC10EE2044A3C60003C045 /* Products */,
     | // Sets the build or server directive 33CC10EE2044A3C60003C045 /* Products */,. Changing it affects the owning tool’s configuration.
 130 | 				D73912EC22F37F3D000D13A0 /* Frameworks */,
     | // Sets the build or server directive D73912EC22F37F3D000D13A0 /* Frameworks */,. Changing it affects the owning tool’s configuration.
 131 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 132 | 			sourceTree = "<group>";
     | // Sets the build or server directive sourceTree. Changing it affects the owning tool’s configuration.
 133 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 134 | 		33CC10EE2044A3C60003C045 /* Products */ = {
     | // Sets the build or server directive 33CC10EE2044A3C60003C045 /* Products */. Changing it affects the owning tool’s configuration.
 135 | 			isa = PBXGroup;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 136 | 			children = (
     | // Sets the build or server directive children. Changing it affects the owning tool’s configuration.
 137 | 				33CC10ED2044A3C60003C045 /* jastipgo.app */,
     | // Sets the build or server directive 33CC10ED2044A3C60003C045 /* jastipgo.app */,. Changing it affects the owning tool’s configuration.
 138 | 				331C80D5294CF71000263BE5 /* RunnerTests.xctest */,
     | // Sets the build or server directive 331C80D5294CF71000263BE5 /* RunnerTests.xctest */,. Changing it affects the owning tool’s configuration.
 139 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 140 | 			name = Products;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 141 | 			sourceTree = "<group>";
     | // Sets the build or server directive sourceTree. Changing it affects the owning tool’s configuration.
 142 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 143 | 		33CC11242044D66E0003C045 /* Resources */ = {
     | // Sets the build or server directive 33CC11242044D66E0003C045 /* Resources */. Changing it affects the owning tool’s configuration.
 144 | 			isa = PBXGroup;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 145 | 			children = (
     | // Sets the build or server directive children. Changing it affects the owning tool’s configuration.
 146 | 				33CC10F22044A3C60003C045 /* Assets.xcassets */,
     | // Sets the build or server directive 33CC10F22044A3C60003C045 /* Assets.xcassets */,. Changing it affects the owning tool’s configuration.
 147 | 				33CC10F42044A3C60003C045 /* MainMenu.xib */,
     | // Sets the build or server directive 33CC10F42044A3C60003C045 /* MainMenu.xib */,. Changing it affects the owning tool’s configuration.
 148 | 				33CC10F72044A3C60003C045 /* Info.plist */,
     | // Sets the build or server directive 33CC10F72044A3C60003C045 /* Info.plist */,. Changing it affects the owning tool’s configuration.
 149 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 150 | 			name = Resources;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 151 | 			path = ..;
     | // Sets the build or server directive path. Changing it affects the owning tool’s configuration.
 152 | 			sourceTree = "<group>";
     | // Sets the build or server directive sourceTree. Changing it affects the owning tool’s configuration.
 153 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 154 | 		33CEB47122A05771004F2AC0 /* Flutter */ = {
     | // Sets the build or server directive 33CEB47122A05771004F2AC0 /* Flutter */. Changing it affects the owning tool’s configuration.
 155 | 			isa = PBXGroup;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 156 | 			children = (
     | // Sets the build or server directive children. Changing it affects the owning tool’s configuration.
 157 | 				78E0A7A72DC9AD7400C4905E /* FlutterGeneratedPluginSwiftPackage */,
     | // Sets the build or server directive 78E0A7A72DC9AD7400C4905E /* FlutterGeneratedPluginSwiftPackage */,. Changing it affects the owning tool’s configuration.
 158 | 				335BBD1A22A9A15E00E9071D /* GeneratedPluginRegistrant.swift */,
     | // Sets the build or server directive 335BBD1A22A9A15E00E9071D /* GeneratedPluginRegistrant.swift */,. Changing it affects the owning tool’s configuration.
 159 | 				33CEB47222A05771004F2AC0 /* Flutter-Debug.xcconfig */,
     | // Sets the build or server directive 33CEB47222A05771004F2AC0 /* Flutter-Debug.xcconfig */,. Changing it affects the owning tool’s configuration.
 160 | 				33CEB47422A05771004F2AC0 /* Flutter-Release.xcconfig */,
     | // Sets the build or server directive 33CEB47422A05771004F2AC0 /* Flutter-Release.xcconfig */,. Changing it affects the owning tool’s configuration.
 161 | 				33CEB47722A0578A004F2AC0 /* Flutter-Generated.xcconfig */,
     | // Sets the build or server directive 33CEB47722A0578A004F2AC0 /* Flutter-Generated.xcconfig */,. Changing it affects the owning tool’s configuration.
 162 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 163 | 			path = Flutter;
     | // Sets the build or server directive path. Changing it affects the owning tool’s configuration.
 164 | 			sourceTree = "<group>";
     | // Sets the build or server directive sourceTree. Changing it affects the owning tool’s configuration.
 165 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 166 | 		33FAB671232836740065AC1E /* Runner */ = {
     | // Sets the build or server directive 33FAB671232836740065AC1E /* Runner */. Changing it affects the owning tool’s configuration.
 167 | 			isa = PBXGroup;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 168 | 			children = (
     | // Sets the build or server directive children. Changing it affects the owning tool’s configuration.
 169 | 				33CC10F02044A3C60003C045 /* AppDelegate.swift */,
     | // Sets the build or server directive 33CC10F02044A3C60003C045 /* AppDelegate.swift */,. Changing it affects the owning tool’s configuration.
 170 | 				33CC11122044BFA00003C045 /* MainFlutterWindow.swift */,
     | // Sets the build or server directive 33CC11122044BFA00003C045 /* MainFlutterWindow.swift */,. Changing it affects the owning tool’s configuration.
 171 | 				33E51913231747F40026EE4D /* DebugProfile.entitlements */,
     | // Sets the build or server directive 33E51913231747F40026EE4D /* DebugProfile.entitlements */,. Changing it affects the owning tool’s configuration.
 172 | 				33E51914231749380026EE4D /* Release.entitlements */,
     | // Sets the build or server directive 33E51914231749380026EE4D /* Release.entitlements */,. Changing it affects the owning tool’s configuration.
 173 | 				33CC11242044D66E0003C045 /* Resources */,
     | // Sets the build or server directive 33CC11242044D66E0003C045 /* Resources */,. Changing it affects the owning tool’s configuration.
 174 | 				33BA886A226E78AF003329D5 /* Configs */,
     | // Sets the build or server directive 33BA886A226E78AF003329D5 /* Configs */,. Changing it affects the owning tool’s configuration.
 175 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 176 | 			path = Runner;
     | // Sets the build or server directive path. Changing it affects the owning tool’s configuration.
 177 | 			sourceTree = "<group>";
     | // Sets the build or server directive sourceTree. Changing it affects the owning tool’s configuration.
 178 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 179 | 		D73912EC22F37F3D000D13A0 /* Frameworks */ = {
     | // Sets the build or server directive D73912EC22F37F3D000D13A0 /* Frameworks */. Changing it affects the owning tool’s configuration.
 180 | 			isa = PBXGroup;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 181 | 			children = (
     | // Sets the build or server directive children. Changing it affects the owning tool’s configuration.
 182 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 183 | 			name = Frameworks;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 184 | 			sourceTree = "<group>";
     | // Sets the build or server directive sourceTree. Changing it affects the owning tool’s configuration.
 185 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 186 | /* End PBXGroup section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 187 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 188 | /* Begin PBXNativeTarget section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 189 | 		331C80D4294CF70F00263BE5 /* RunnerTests */ = {
     | // Sets the build or server directive 331C80D4294CF70F00263BE5 /* RunnerTests */. Changing it affects the owning tool’s configuration.
 190 | 			isa = PBXNativeTarget;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 191 | 			buildConfigurationList = 331C80DE294CF71000263BE5 /* Build configuration list for PBXNativeTarget "RunnerTests" */;
     | // Sets the build or server directive buildConfigurationList. Changing it affects the owning tool’s configuration.
 192 | 			buildPhases = (
     | // Sets the build or server directive buildPhases. Changing it affects the owning tool’s configuration.
 193 | 				331C80D1294CF70F00263BE5 /* Sources */,
     | // Sets the build or server directive 331C80D1294CF70F00263BE5 /* Sources */,. Changing it affects the owning tool’s configuration.
 194 | 				331C80D2294CF70F00263BE5 /* Frameworks */,
     | // Sets the build or server directive 331C80D2294CF70F00263BE5 /* Frameworks */,. Changing it affects the owning tool’s configuration.
 195 | 				331C80D3294CF70F00263BE5 /* Resources */,
     | // Sets the build or server directive 331C80D3294CF70F00263BE5 /* Resources */,. Changing it affects the owning tool’s configuration.
 196 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 197 | 			buildRules = (
     | // Sets the build or server directive buildRules. Changing it affects the owning tool’s configuration.
 198 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 199 | 			dependencies = (
     | // Sets the build or server directive dependencies. Changing it affects the owning tool’s configuration.
 200 | 				331C80DA294CF71000263BE5 /* PBXTargetDependency */,
     | // Sets the build or server directive 331C80DA294CF71000263BE5 /* PBXTargetDependency */,. Changing it affects the owning tool’s configuration.
 201 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 202 | 			name = RunnerTests;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 203 | 			productName = RunnerTests;
     | // Sets the build or server directive productName. Changing it affects the owning tool’s configuration.
 204 | 			productReference = 331C80D5294CF71000263BE5 /* RunnerTests.xctest */;
     | // Sets the build or server directive productReference. Changing it affects the owning tool’s configuration.
 205 | 			productType = "com.apple.product-type.bundle.unit-test";
     | // Sets the build or server directive productType. Changing it affects the owning tool’s configuration.
 206 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 207 | 		33CC10EC2044A3C60003C045 /* Runner */ = {
     | // Sets the build or server directive 33CC10EC2044A3C60003C045 /* Runner */. Changing it affects the owning tool’s configuration.
 208 | 			isa = PBXNativeTarget;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 209 | 			buildConfigurationList = 33CC10FB2044A3C60003C045 /* Build configuration list for PBXNativeTarget "Runner" */;
     | // Sets the build or server directive buildConfigurationList. Changing it affects the owning tool’s configuration.
 210 | 			buildPhases = (
     | // Sets the build or server directive buildPhases. Changing it affects the owning tool’s configuration.
 211 | 				33CC10E92044A3C60003C045 /* Sources */,
     | // Sets the build or server directive 33CC10E92044A3C60003C045 /* Sources */,. Changing it affects the owning tool’s configuration.
 212 | 				33CC10EA2044A3C60003C045 /* Frameworks */,
     | // Sets the build or server directive 33CC10EA2044A3C60003C045 /* Frameworks */,. Changing it affects the owning tool’s configuration.
 213 | 				33CC10EB2044A3C60003C045 /* Resources */,
     | // Sets the build or server directive 33CC10EB2044A3C60003C045 /* Resources */,. Changing it affects the owning tool’s configuration.
 214 | 				33CC110E2044A8840003C045 /* Bundle Framework */,
     | // Sets the build or server directive 33CC110E2044A8840003C045 /* Bundle Framework */,. Changing it affects the owning tool’s configuration.
 215 | 				3399D490228B24CF009A79C7 /* ShellScript */,
     | // Sets the build or server directive 3399D490228B24CF009A79C7 /* ShellScript */,. Changing it affects the owning tool’s configuration.
 216 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 217 | 			buildRules = (
     | // Sets the build or server directive buildRules. Changing it affects the owning tool’s configuration.
 218 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 219 | 			dependencies = (
     | // Sets the build or server directive dependencies. Changing it affects the owning tool’s configuration.
 220 | 				33CC11202044C79F0003C045 /* PBXTargetDependency */,
     | // Sets the build or server directive 33CC11202044C79F0003C045 /* PBXTargetDependency */,. Changing it affects the owning tool’s configuration.
 221 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 222 | 			name = Runner;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 223 | 			packageProductDependencies = (
     | // Sets the build or server directive packageProductDependencies. Changing it affects the owning tool’s configuration.
 224 | 				78A3181F2AECB46A00862997 /* FlutterGeneratedPluginSwiftPackage */,
     | // Sets the build or server directive 78A3181F2AECB46A00862997 /* FlutterGeneratedPluginSwiftPackage */,. Changing it affects the owning tool’s configuration.
 225 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 226 | 			productName = Runner;
     | // Sets the build or server directive productName. Changing it affects the owning tool’s configuration.
 227 | 			productReference = 33CC10ED2044A3C60003C045 /* jastipgo.app */;
     | // Sets the build or server directive productReference. Changing it affects the owning tool’s configuration.
 228 | 			productType = "com.apple.product-type.application";
     | // Sets the build or server directive productType. Changing it affects the owning tool’s configuration.
 229 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 230 | /* End PBXNativeTarget section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 231 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 232 | /* Begin PBXProject section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 233 | 		33CC10E52044A3C60003C045 /* Project object */ = {
     | // Sets the build or server directive 33CC10E52044A3C60003C045 /* Project object */. Changing it affects the owning tool’s configuration.
 234 | 			isa = PBXProject;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 235 | 			attributes = {
     | // Sets the build or server directive attributes. Changing it affects the owning tool’s configuration.
 236 | 				BuildIndependentTargetsInParallel = YES;
     | // Sets the build or server directive BuildIndependentTargetsInParallel. Changing it affects the owning tool’s configuration.
 237 | 				LastSwiftUpdateCheck = 0920;
     | // Sets the build or server directive LastSwiftUpdateCheck. Changing it affects the owning tool’s configuration.
 238 | 				LastUpgradeCheck = 1510;
     | // Sets the build or server directive LastUpgradeCheck. Changing it affects the owning tool’s configuration.
 239 | 				ORGANIZATIONNAME = "";
     | // Sets the build or server directive ORGANIZATIONNAME. Changing it affects the owning tool’s configuration.
 240 | 				TargetAttributes = {
     | // Sets the build or server directive TargetAttributes. Changing it affects the owning tool’s configuration.
 241 | 					331C80D4294CF70F00263BE5 = {
     | // Sets the build or server directive 331C80D4294CF70F00263BE5. Changing it affects the owning tool’s configuration.
 242 | 						CreatedOnToolsVersion = 14.0;
     | // Sets the build or server directive CreatedOnToolsVersion. Changing it affects the owning tool’s configuration.
 243 | 						TestTargetID = 33CC10EC2044A3C60003C045;
     | // Sets the build or server directive TestTargetID. Changing it affects the owning tool’s configuration.
 244 | 					};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 245 | 					33CC10EC2044A3C60003C045 = {
     | // Sets the build or server directive 33CC10EC2044A3C60003C045. Changing it affects the owning tool’s configuration.
 246 | 						CreatedOnToolsVersion = 9.2;
     | // Sets the build or server directive CreatedOnToolsVersion. Changing it affects the owning tool’s configuration.
 247 | 						LastSwiftMigration = 1100;
     | // Sets the build or server directive LastSwiftMigration. Changing it affects the owning tool’s configuration.
 248 | 						ProvisioningStyle = Automatic;
     | // Sets the build or server directive ProvisioningStyle. Changing it affects the owning tool’s configuration.
 249 | 						SystemCapabilities = {
     | // Sets the build or server directive SystemCapabilities. Changing it affects the owning tool’s configuration.
 250 | 							com.apple.Sandbox = {
     | // Sets the build or server directive com.apple.Sandbox. Changing it affects the owning tool’s configuration.
 251 | 								enabled = 1;
     | // Sets the build or server directive enabled. Changing it affects the owning tool’s configuration.
 252 | 							};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 253 | 						};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 254 | 					};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 255 | 					33CC111A2044C6BA0003C045 = {
     | // Sets the build or server directive 33CC111A2044C6BA0003C045. Changing it affects the owning tool’s configuration.
 256 | 						CreatedOnToolsVersion = 9.2;
     | // Sets the build or server directive CreatedOnToolsVersion. Changing it affects the owning tool’s configuration.
 257 | 						ProvisioningStyle = Manual;
     | // Sets the build or server directive ProvisioningStyle. Changing it affects the owning tool’s configuration.
 258 | 					};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 259 | 				};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 260 | 			};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 261 | 			buildConfigurationList = 33CC10E82044A3C60003C045 /* Build configuration list for PBXProject "Runner" */;
     | // Sets the build or server directive buildConfigurationList. Changing it affects the owning tool’s configuration.
 262 | 			compatibilityVersion = "Xcode 9.3";
     | // Sets the build or server directive compatibilityVersion. Changing it affects the owning tool’s configuration.
 263 | 			developmentRegion = en;
     | // Sets the build or server directive developmentRegion. Changing it affects the owning tool’s configuration.
 264 | 			hasScannedForEncodings = 0;
     | // Sets the build or server directive hasScannedForEncodings. Changing it affects the owning tool’s configuration.
 265 | 			knownRegions = (
     | // Sets the build or server directive knownRegions. Changing it affects the owning tool’s configuration.
 266 | 				en,
     | // Sets the build or server directive en,. Changing it affects the owning tool’s configuration.
 267 | 				Base,
     | // Sets the build or server directive Base,. Changing it affects the owning tool’s configuration.
 268 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 269 | 			mainGroup = 33CC10E42044A3C60003C045;
     | // Sets the build or server directive mainGroup. Changing it affects the owning tool’s configuration.
 270 | 			packageReferences = (
     | // Sets the build or server directive packageReferences. Changing it affects the owning tool’s configuration.
 271 | 				781AD8BC2B33823900A9FFBB /* XCLocalSwiftPackageReference "Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage" */,
     | // Sets the build or server directive 781AD8BC2B33823900A9FFBB /* XCLocalSwiftPackageReference "Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage" */,. Changing it affects the owning tool’s configuration.
 272 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 273 | 			productRefGroup = 33CC10EE2044A3C60003C045 /* Products */;
     | // Sets the build or server directive productRefGroup. Changing it affects the owning tool’s configuration.
 274 | 			projectDirPath = "";
     | // Sets the build or server directive projectDirPath. Changing it affects the owning tool’s configuration.
 275 | 			projectRoot = "";
     | // Sets the build or server directive projectRoot. Changing it affects the owning tool’s configuration.
 276 | 			targets = (
     | // Sets the build or server directive targets. Changing it affects the owning tool’s configuration.
 277 | 				33CC10EC2044A3C60003C045 /* Runner */,
     | // Sets the build or server directive 33CC10EC2044A3C60003C045 /* Runner */,. Changing it affects the owning tool’s configuration.
 278 | 				331C80D4294CF70F00263BE5 /* RunnerTests */,
     | // Sets the build or server directive 331C80D4294CF70F00263BE5 /* RunnerTests */,. Changing it affects the owning tool’s configuration.
 279 | 				33CC111A2044C6BA0003C045 /* Flutter Assemble */,
     | // Sets the build or server directive 33CC111A2044C6BA0003C045 /* Flutter Assemble */,. Changing it affects the owning tool’s configuration.
 280 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 281 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 282 | /* End PBXProject section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 283 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 284 | /* Begin PBXResourcesBuildPhase section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 285 | 		331C80D3294CF70F00263BE5 /* Resources */ = {
     | // Sets the build or server directive 331C80D3294CF70F00263BE5 /* Resources */. Changing it affects the owning tool’s configuration.
 286 | 			isa = PBXResourcesBuildPhase;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 287 | 			buildActionMask = 2147483647;
     | // Sets the build or server directive buildActionMask. Changing it affects the owning tool’s configuration.
 288 | 			files = (
     | // Sets the build or server directive files. Changing it affects the owning tool’s configuration.
 289 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 290 | 			runOnlyForDeploymentPostprocessing = 0;
     | // Sets the build or server directive runOnlyForDeploymentPostprocessing. Changing it affects the owning tool’s configuration.
 291 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 292 | 		33CC10EB2044A3C60003C045 /* Resources */ = {
     | // Sets the build or server directive 33CC10EB2044A3C60003C045 /* Resources */. Changing it affects the owning tool’s configuration.
 293 | 			isa = PBXResourcesBuildPhase;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 294 | 			buildActionMask = 2147483647;
     | // Sets the build or server directive buildActionMask. Changing it affects the owning tool’s configuration.
 295 | 			files = (
     | // Sets the build or server directive files. Changing it affects the owning tool’s configuration.
 296 | 				33CC10F32044A3C60003C045 /* Assets.xcassets in Resources */,
     | // Sets the build or server directive 33CC10F32044A3C60003C045 /* Assets.xcassets in Resources */,. Changing it affects the owning tool’s configuration.
 297 | 				33CC10F62044A3C60003C045 /* MainMenu.xib in Resources */,
     | // Sets the build or server directive 33CC10F62044A3C60003C045 /* MainMenu.xib in Resources */,. Changing it affects the owning tool’s configuration.
 298 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 299 | 			runOnlyForDeploymentPostprocessing = 0;
     | // Sets the build or server directive runOnlyForDeploymentPostprocessing. Changing it affects the owning tool’s configuration.
 300 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 301 | /* End PBXResourcesBuildPhase section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 302 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 303 | /* Begin PBXShellScriptBuildPhase section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 304 | 		3399D490228B24CF009A79C7 /* ShellScript */ = {
     | // Sets the build or server directive 3399D490228B24CF009A79C7 /* ShellScript */. Changing it affects the owning tool’s configuration.
 305 | 			isa = PBXShellScriptBuildPhase;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 306 | 			alwaysOutOfDate = 1;
     | // Sets the build or server directive alwaysOutOfDate. Changing it affects the owning tool’s configuration.
 307 | 			buildActionMask = 2147483647;
     | // Sets the build or server directive buildActionMask. Changing it affects the owning tool’s configuration.
 308 | 			files = (
     | // Sets the build or server directive files. Changing it affects the owning tool’s configuration.
 309 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 310 | 			inputFileListPaths = (
     | // Sets the build or server directive inputFileListPaths. Changing it affects the owning tool’s configuration.
 311 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 312 | 			inputPaths = (
     | // Sets the build or server directive inputPaths. Changing it affects the owning tool’s configuration.
 313 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 314 | 			outputFileListPaths = (
     | // Sets the build or server directive outputFileListPaths. Changing it affects the owning tool’s configuration.
 315 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 316 | 			outputPaths = (
     | // Sets the build or server directive outputPaths. Changing it affects the owning tool’s configuration.
 317 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 318 | 			runOnlyForDeploymentPostprocessing = 0;
     | // Sets the build or server directive runOnlyForDeploymentPostprocessing. Changing it affects the owning tool’s configuration.
 319 | 			shellPath = /bin/sh;
     | // Sets the build or server directive shellPath. Changing it affects the owning tool’s configuration.
 320 | 			shellScript = "echo \"$PRODUCT_NAME.app\" > \"$PROJECT_DIR\"/Flutter/ephemeral/.app_filename && \"$FLUTTER_ROOT\"/packages/flutter_tools/bin/macos_assemble.sh embed\n";
     | // Sets the build or server directive shellScript. Changing it affects the owning tool’s configuration.
 321 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 322 | 		33CC111E2044C6BF0003C045 /* ShellScript */ = {
     | // Sets the build or server directive 33CC111E2044C6BF0003C045 /* ShellScript */. Changing it affects the owning tool’s configuration.
 323 | 			isa = PBXShellScriptBuildPhase;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 324 | 			buildActionMask = 2147483647;
     | // Sets the build or server directive buildActionMask. Changing it affects the owning tool’s configuration.
 325 | 			files = (
     | // Sets the build or server directive files. Changing it affects the owning tool’s configuration.
 326 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 327 | 			inputFileListPaths = (
     | // Sets the build or server directive inputFileListPaths. Changing it affects the owning tool’s configuration.
 328 | 				Flutter/ephemeral/FlutterInputs.xcfilelist,
     | // Sets the build or server directive Flutter/ephemeral/FlutterInputs.xcfilelist,. Changing it affects the owning tool’s configuration.
 329 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 330 | 			inputPaths = (
     | // Sets the build or server directive inputPaths. Changing it affects the owning tool’s configuration.
 331 | 				Flutter/ephemeral/tripwire,
     | // Sets the build or server directive Flutter/ephemeral/tripwire,. Changing it affects the owning tool’s configuration.
 332 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 333 | 			outputFileListPaths = (
     | // Sets the build or server directive outputFileListPaths. Changing it affects the owning tool’s configuration.
 334 | 				Flutter/ephemeral/FlutterOutputs.xcfilelist,
     | // Sets the build or server directive Flutter/ephemeral/FlutterOutputs.xcfilelist,. Changing it affects the owning tool’s configuration.
 335 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 336 | 			outputPaths = (
     | // Sets the build or server directive outputPaths. Changing it affects the owning tool’s configuration.
 337 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 338 | 			runOnlyForDeploymentPostprocessing = 0;
     | // Sets the build or server directive runOnlyForDeploymentPostprocessing. Changing it affects the owning tool’s configuration.
 339 | 			shellPath = /bin/sh;
     | // Sets the build or server directive shellPath. Changing it affects the owning tool’s configuration.
 340 | 			shellScript = "\"$FLUTTER_ROOT\"/packages/flutter_tools/bin/macos_assemble.sh && touch Flutter/ephemeral/tripwire";
     | // Sets the build or server directive shellScript. Changing it affects the owning tool’s configuration.
 341 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 342 | /* End PBXShellScriptBuildPhase section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 343 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 344 | /* Begin PBXSourcesBuildPhase section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 345 | 		331C80D1294CF70F00263BE5 /* Sources */ = {
     | // Sets the build or server directive 331C80D1294CF70F00263BE5 /* Sources */. Changing it affects the owning tool’s configuration.
 346 | 			isa = PBXSourcesBuildPhase;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 347 | 			buildActionMask = 2147483647;
     | // Sets the build or server directive buildActionMask. Changing it affects the owning tool’s configuration.
 348 | 			files = (
     | // Sets the build or server directive files. Changing it affects the owning tool’s configuration.
 349 | 				331C80D8294CF71000263BE5 /* RunnerTests.swift in Sources */,
     | // Sets the build or server directive 331C80D8294CF71000263BE5 /* RunnerTests.swift in Sources */,. Changing it affects the owning tool’s configuration.
 350 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 351 | 			runOnlyForDeploymentPostprocessing = 0;
     | // Sets the build or server directive runOnlyForDeploymentPostprocessing. Changing it affects the owning tool’s configuration.
 352 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 353 | 		33CC10E92044A3C60003C045 /* Sources */ = {
     | // Sets the build or server directive 33CC10E92044A3C60003C045 /* Sources */. Changing it affects the owning tool’s configuration.
 354 | 			isa = PBXSourcesBuildPhase;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 355 | 			buildActionMask = 2147483647;
     | // Sets the build or server directive buildActionMask. Changing it affects the owning tool’s configuration.
 356 | 			files = (
     | // Sets the build or server directive files. Changing it affects the owning tool’s configuration.
 357 | 				33CC11132044BFA00003C045 /* MainFlutterWindow.swift in Sources */,
     | // Sets the build or server directive 33CC11132044BFA00003C045 /* MainFlutterWindow.swift in Sources */,. Changing it affects the owning tool’s configuration.
 358 | 				33CC10F12044A3C60003C045 /* AppDelegate.swift in Sources */,
     | // Sets the build or server directive 33CC10F12044A3C60003C045 /* AppDelegate.swift in Sources */,. Changing it affects the owning tool’s configuration.
 359 | 				335BBD1B22A9A15E00E9071D /* GeneratedPluginRegistrant.swift in Sources */,
     | // Sets the build or server directive 335BBD1B22A9A15E00E9071D /* GeneratedPluginRegistrant.swift in Sources */,. Changing it affects the owning tool’s configuration.
 360 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 361 | 			runOnlyForDeploymentPostprocessing = 0;
     | // Sets the build or server directive runOnlyForDeploymentPostprocessing. Changing it affects the owning tool’s configuration.
 362 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 363 | /* End PBXSourcesBuildPhase section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 364 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 365 | /* Begin PBXTargetDependency section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 366 | 		331C80DA294CF71000263BE5 /* PBXTargetDependency */ = {
     | // Sets the build or server directive 331C80DA294CF71000263BE5 /* PBXTargetDependency */. Changing it affects the owning tool’s configuration.
 367 | 			isa = PBXTargetDependency;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 368 | 			target = 33CC10EC2044A3C60003C045 /* Runner */;
     | // Sets the build or server directive target. Changing it affects the owning tool’s configuration.
 369 | 			targetProxy = 331C80D9294CF71000263BE5 /* PBXContainerItemProxy */;
     | // Sets the build or server directive targetProxy. Changing it affects the owning tool’s configuration.
 370 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 371 | 		33CC11202044C79F0003C045 /* PBXTargetDependency */ = {
     | // Sets the build or server directive 33CC11202044C79F0003C045 /* PBXTargetDependency */. Changing it affects the owning tool’s configuration.
 372 | 			isa = PBXTargetDependency;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 373 | 			target = 33CC111A2044C6BA0003C045 /* Flutter Assemble */;
     | // Sets the build or server directive target. Changing it affects the owning tool’s configuration.
 374 | 			targetProxy = 33CC111F2044C79F0003C045 /* PBXContainerItemProxy */;
     | // Sets the build or server directive targetProxy. Changing it affects the owning tool’s configuration.
 375 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 376 | /* End PBXTargetDependency section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 377 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 378 | /* Begin PBXVariantGroup section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 379 | 		33CC10F42044A3C60003C045 /* MainMenu.xib */ = {
     | // Sets the build or server directive 33CC10F42044A3C60003C045 /* MainMenu.xib */. Changing it affects the owning tool’s configuration.
 380 | 			isa = PBXVariantGroup;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 381 | 			children = (
     | // Sets the build or server directive children. Changing it affects the owning tool’s configuration.
 382 | 				33CC10F52044A3C60003C045 /* Base */,
     | // Sets the build or server directive 33CC10F52044A3C60003C045 /* Base */,. Changing it affects the owning tool’s configuration.
 383 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 384 | 			name = MainMenu.xib;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 385 | 			path = Runner;
     | // Sets the build or server directive path. Changing it affects the owning tool’s configuration.
 386 | 			sourceTree = "<group>";
     | // Sets the build or server directive sourceTree. Changing it affects the owning tool’s configuration.
 387 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 388 | /* End PBXVariantGroup section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 389 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 390 | /* Begin XCBuildConfiguration section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 391 | 		331C80DB294CF71000263BE5 /* Debug */ = {
     | // Sets the build or server directive 331C80DB294CF71000263BE5 /* Debug */. Changing it affects the owning tool’s configuration.
 392 | 			isa = XCBuildConfiguration;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 393 | 			buildSettings = {
     | // Sets the build or server directive buildSettings. Changing it affects the owning tool’s configuration.
 394 | 				BUNDLE_LOADER = "$(TEST_HOST)";
     | // Sets the build or server directive BUNDLE_LOADER. Changing it affects the owning tool’s configuration.
 395 | 				CURRENT_PROJECT_VERSION = 1;
     | // Sets the build or server directive CURRENT_PROJECT_VERSION. Changing it affects the owning tool’s configuration.
 396 | 				GENERATE_INFOPLIST_FILE = YES;
     | // Sets the build or server directive GENERATE_INFOPLIST_FILE. Changing it affects the owning tool’s configuration.
 397 | 				MARKETING_VERSION = 1.0;
     | // Sets the build or server directive MARKETING_VERSION. Changing it affects the owning tool’s configuration.
 398 | 				PRODUCT_BUNDLE_IDENTIFIER = com.example.jastipgo.RunnerTests;
     | // Sets the build or server directive PRODUCT_BUNDLE_IDENTIFIER. Changing it affects the owning tool’s configuration.
 399 | 				PRODUCT_NAME = "$(TARGET_NAME)";
     | // Sets the build or server directive PRODUCT_NAME. Changing it affects the owning tool’s configuration.
 400 | 				SWIFT_VERSION = 5.0;
     | // Sets the build or server directive SWIFT_VERSION. Changing it affects the owning tool’s configuration.
 401 | 				TEST_HOST = "$(BUILT_PRODUCTS_DIR)/jastipgo.app/$(BUNDLE_EXECUTABLE_FOLDER_PATH)/jastipgo";
     | // Sets the build or server directive TEST_HOST. Changing it affects the owning tool’s configuration.
 402 | 			};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 403 | 			name = Debug;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 404 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 405 | 		331C80DC294CF71000263BE5 /* Release */ = {
     | // Sets the build or server directive 331C80DC294CF71000263BE5 /* Release */. Changing it affects the owning tool’s configuration.
 406 | 			isa = XCBuildConfiguration;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 407 | 			buildSettings = {
     | // Sets the build or server directive buildSettings. Changing it affects the owning tool’s configuration.
 408 | 				BUNDLE_LOADER = "$(TEST_HOST)";
     | // Sets the build or server directive BUNDLE_LOADER. Changing it affects the owning tool’s configuration.
 409 | 				CURRENT_PROJECT_VERSION = 1;
     | // Sets the build or server directive CURRENT_PROJECT_VERSION. Changing it affects the owning tool’s configuration.
 410 | 				GENERATE_INFOPLIST_FILE = YES;
     | // Sets the build or server directive GENERATE_INFOPLIST_FILE. Changing it affects the owning tool’s configuration.
 411 | 				MARKETING_VERSION = 1.0;
     | // Sets the build or server directive MARKETING_VERSION. Changing it affects the owning tool’s configuration.
 412 | 				PRODUCT_BUNDLE_IDENTIFIER = com.example.jastipgo.RunnerTests;
     | // Sets the build or server directive PRODUCT_BUNDLE_IDENTIFIER. Changing it affects the owning tool’s configuration.
 413 | 				PRODUCT_NAME = "$(TARGET_NAME)";
     | // Sets the build or server directive PRODUCT_NAME. Changing it affects the owning tool’s configuration.
 414 | 				SWIFT_VERSION = 5.0;
     | // Sets the build or server directive SWIFT_VERSION. Changing it affects the owning tool’s configuration.
 415 | 				TEST_HOST = "$(BUILT_PRODUCTS_DIR)/jastipgo.app/$(BUNDLE_EXECUTABLE_FOLDER_PATH)/jastipgo";
     | // Sets the build or server directive TEST_HOST. Changing it affects the owning tool’s configuration.
 416 | 			};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 417 | 			name = Release;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 418 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 419 | 		331C80DD294CF71000263BE5 /* Profile */ = {
     | // Sets the build or server directive 331C80DD294CF71000263BE5 /* Profile */. Changing it affects the owning tool’s configuration.
 420 | 			isa = XCBuildConfiguration;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 421 | 			buildSettings = {
     | // Sets the build or server directive buildSettings. Changing it affects the owning tool’s configuration.
 422 | 				BUNDLE_LOADER = "$(TEST_HOST)";
     | // Sets the build or server directive BUNDLE_LOADER. Changing it affects the owning tool’s configuration.
 423 | 				CURRENT_PROJECT_VERSION = 1;
     | // Sets the build or server directive CURRENT_PROJECT_VERSION. Changing it affects the owning tool’s configuration.
 424 | 				GENERATE_INFOPLIST_FILE = YES;
     | // Sets the build or server directive GENERATE_INFOPLIST_FILE. Changing it affects the owning tool’s configuration.
 425 | 				MARKETING_VERSION = 1.0;
     | // Sets the build or server directive MARKETING_VERSION. Changing it affects the owning tool’s configuration.
 426 | 				PRODUCT_BUNDLE_IDENTIFIER = com.example.jastipgo.RunnerTests;
     | // Sets the build or server directive PRODUCT_BUNDLE_IDENTIFIER. Changing it affects the owning tool’s configuration.
 427 | 				PRODUCT_NAME = "$(TARGET_NAME)";
     | // Sets the build or server directive PRODUCT_NAME. Changing it affects the owning tool’s configuration.
 428 | 				SWIFT_VERSION = 5.0;
     | // Sets the build or server directive SWIFT_VERSION. Changing it affects the owning tool’s configuration.
 429 | 				TEST_HOST = "$(BUILT_PRODUCTS_DIR)/jastipgo.app/$(BUNDLE_EXECUTABLE_FOLDER_PATH)/jastipgo";
     | // Sets the build or server directive TEST_HOST. Changing it affects the owning tool’s configuration.
 430 | 			};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 431 | 			name = Profile;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 432 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 433 | 		338D0CE9231458BD00FA5F75 /* Profile */ = {
     | // Sets the build or server directive 338D0CE9231458BD00FA5F75 /* Profile */. Changing it affects the owning tool’s configuration.
 434 | 			isa = XCBuildConfiguration;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 435 | 			baseConfigurationReference = 7AFA3C8E1D35360C0083082E /* Release.xcconfig */;
     | // Sets the build or server directive baseConfigurationReference. Changing it affects the owning tool’s configuration.
 436 | 			buildSettings = {
     | // Sets the build or server directive buildSettings. Changing it affects the owning tool’s configuration.
 437 | 				ALWAYS_SEARCH_USER_PATHS = NO;
     | // Sets the build or server directive ALWAYS_SEARCH_USER_PATHS. Changing it affects the owning tool’s configuration.
 438 | 				ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS = YES;
     | // Sets the build or server directive ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS. Changing it affects the owning tool’s configuration.
 439 | 				CLANG_ANALYZER_NONNULL = YES;
     | // Sets the build or server directive CLANG_ANALYZER_NONNULL. Changing it affects the owning tool’s configuration.
 440 | 				CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION = YES_AGGRESSIVE;
     | // Sets the build or server directive CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION. Changing it affects the owning tool’s configuration.
 441 | 				CLANG_CXX_LANGUAGE_STANDARD = "gnu++14";
     | // Sets the build or server directive CLANG_CXX_LANGUAGE_STANDARD. Changing it affects the owning tool’s configuration.
 442 | 				CLANG_CXX_LIBRARY = "libc++";
     | // Sets the build or server directive CLANG_CXX_LIBRARY. Changing it affects the owning tool’s configuration.
 443 | 				CLANG_ENABLE_MODULES = YES;
     | // Sets the build or server directive CLANG_ENABLE_MODULES. Changing it affects the owning tool’s configuration.
 444 | 				CLANG_ENABLE_OBJC_ARC = YES;
     | // Sets the build or server directive CLANG_ENABLE_OBJC_ARC. Changing it affects the owning tool’s configuration.
 445 | 				CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING = YES;
     | // Sets the build or server directive CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING. Changing it affects the owning tool’s configuration.
 446 | 				CLANG_WARN_BOOL_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_BOOL_CONVERSION. Changing it affects the owning tool’s configuration.
 447 | 				CLANG_WARN_CONSTANT_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_CONSTANT_CONVERSION. Changing it affects the owning tool’s configuration.
 448 | 				CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS = YES;
     | // Sets the build or server directive CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS. Changing it affects the owning tool’s configuration.
 449 | 				CLANG_WARN_DIRECT_OBJC_ISA_USAGE = YES_ERROR;
     | // Sets the build or server directive CLANG_WARN_DIRECT_OBJC_ISA_USAGE. Changing it affects the owning tool’s configuration.
 450 | 				CLANG_WARN_DOCUMENTATION_COMMENTS = YES;
     | // Sets the build or server directive CLANG_WARN_DOCUMENTATION_COMMENTS. Changing it affects the owning tool’s configuration.
 451 | 				CLANG_WARN_EMPTY_BODY = YES;
     | // Sets the build or server directive CLANG_WARN_EMPTY_BODY. Changing it affects the owning tool’s configuration.
 452 | 				CLANG_WARN_ENUM_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_ENUM_CONVERSION. Changing it affects the owning tool’s configuration.
 453 | 				CLANG_WARN_INFINITE_RECURSION = YES;
     | // Sets the build or server directive CLANG_WARN_INFINITE_RECURSION. Changing it affects the owning tool’s configuration.
 454 | 				CLANG_WARN_INT_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_INT_CONVERSION. Changing it affects the owning tool’s configuration.
 455 | 				CLANG_WARN_NON_LITERAL_NULL_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_NON_LITERAL_NULL_CONVERSION. Changing it affects the owning tool’s configuration.
 456 | 				CLANG_WARN_OBJC_LITERAL_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_OBJC_LITERAL_CONVERSION. Changing it affects the owning tool’s configuration.
 457 | 				CLANG_WARN_OBJC_ROOT_CLASS = YES_ERROR;
     | // Sets the build or server directive CLANG_WARN_OBJC_ROOT_CLASS. Changing it affects the owning tool’s configuration.
 458 | 				CLANG_WARN_RANGE_LOOP_ANALYSIS = YES;
     | // Sets the build or server directive CLANG_WARN_RANGE_LOOP_ANALYSIS. Changing it affects the owning tool’s configuration.
 459 | 				CLANG_WARN_SUSPICIOUS_MOVE = YES;
     | // Sets the build or server directive CLANG_WARN_SUSPICIOUS_MOVE. Changing it affects the owning tool’s configuration.
 460 | 				CODE_SIGN_IDENTITY = "-";
     | // Sets the build or server directive CODE_SIGN_IDENTITY. Changing it affects the owning tool’s configuration.
 461 | 				COPY_PHASE_STRIP = NO;
     | // Sets the build or server directive COPY_PHASE_STRIP. Changing it affects the owning tool’s configuration.
 462 | 				DEAD_CODE_STRIPPING = YES;
     | // Sets the build or server directive DEAD_CODE_STRIPPING. Changing it affects the owning tool’s configuration.
 463 | 				DEBUG_INFORMATION_FORMAT = "dwarf-with-dsym";
     | // Sets the build or server directive DEBUG_INFORMATION_FORMAT. Changing it affects the owning tool’s configuration.
 464 | 				ENABLE_NS_ASSERTIONS = NO;
     | // Sets the build or server directive ENABLE_NS_ASSERTIONS. Changing it affects the owning tool’s configuration.
 465 | 				ENABLE_STRICT_OBJC_MSGSEND = YES;
     | // Sets the build or server directive ENABLE_STRICT_OBJC_MSGSEND. Changing it affects the owning tool’s configuration.
 466 | 				ENABLE_USER_SCRIPT_SANDBOXING = NO;
     | // Sets the build or server directive ENABLE_USER_SCRIPT_SANDBOXING. Changing it affects the owning tool’s configuration.
 467 | 				GCC_C_LANGUAGE_STANDARD = gnu11;
     | // Sets the build or server directive GCC_C_LANGUAGE_STANDARD. Changing it affects the owning tool’s configuration.
 468 | 				GCC_NO_COMMON_BLOCKS = YES;
     | // Sets the build or server directive GCC_NO_COMMON_BLOCKS. Changing it affects the owning tool’s configuration.
 469 | 				GCC_WARN_64_TO_32_BIT_CONVERSION = YES;
     | // Sets the build or server directive GCC_WARN_64_TO_32_BIT_CONVERSION. Changing it affects the owning tool’s configuration.
 470 | 				GCC_WARN_ABOUT_RETURN_TYPE = YES_ERROR;
     | // Sets the build or server directive GCC_WARN_ABOUT_RETURN_TYPE. Changing it affects the owning tool’s configuration.
 471 | 				GCC_WARN_UNINITIALIZED_AUTOS = YES_AGGRESSIVE;
     | // Sets the build or server directive GCC_WARN_UNINITIALIZED_AUTOS. Changing it affects the owning tool’s configuration.
 472 | 				GCC_WARN_UNUSED_FUNCTION = YES;
     | // Sets the build or server directive GCC_WARN_UNUSED_FUNCTION. Changing it affects the owning tool’s configuration.
 473 | 				GCC_WARN_UNUSED_VARIABLE = YES;
     | // Sets the build or server directive GCC_WARN_UNUSED_VARIABLE. Changing it affects the owning tool’s configuration.
 474 | 				MACOSX_DEPLOYMENT_TARGET = 12.0;
     | // Sets the build or server directive MACOSX_DEPLOYMENT_TARGET. Changing it affects the owning tool’s configuration.
 475 | 				MTL_ENABLE_DEBUG_INFO = NO;
     | // Sets the build or server directive MTL_ENABLE_DEBUG_INFO. Changing it affects the owning tool’s configuration.
 476 | 				SDKROOT = macosx;
     | // Sets the build or server directive SDKROOT. Changing it affects the owning tool’s configuration.
 477 | 				SWIFT_COMPILATION_MODE = wholemodule;
     | // Sets the build or server directive SWIFT_COMPILATION_MODE. Changing it affects the owning tool’s configuration.
 478 | 				SWIFT_OPTIMIZATION_LEVEL = "-O";
     | // Sets the build or server directive SWIFT_OPTIMIZATION_LEVEL. Changing it affects the owning tool’s configuration.
 479 | 			};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 480 | 			name = Profile;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 481 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 482 | 		338D0CEA231458BD00FA5F75 /* Profile */ = {
     | // Sets the build or server directive 338D0CEA231458BD00FA5F75 /* Profile */. Changing it affects the owning tool’s configuration.
 483 | 			isa = XCBuildConfiguration;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 484 | 			baseConfigurationReference = 33E5194F232828860026EE4D /* AppInfo.xcconfig */;
     | // Sets the build or server directive baseConfigurationReference. Changing it affects the owning tool’s configuration.
 485 | 			buildSettings = {
     | // Sets the build or server directive buildSettings. Changing it affects the owning tool’s configuration.
 486 | 				ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
     | // Sets the build or server directive ASSETCATALOG_COMPILER_APPICON_NAME. Changing it affects the owning tool’s configuration.
 487 | 				CLANG_ENABLE_MODULES = YES;
     | // Sets the build or server directive CLANG_ENABLE_MODULES. Changing it affects the owning tool’s configuration.
 488 | 				CODE_SIGN_ENTITLEMENTS = Runner/DebugProfile.entitlements;
     | // Sets the build or server directive CODE_SIGN_ENTITLEMENTS. Changing it affects the owning tool’s configuration.
 489 | 				CODE_SIGN_STYLE = Automatic;
     | // Sets the build or server directive CODE_SIGN_STYLE. Changing it affects the owning tool’s configuration.
 490 | 				COMBINE_HIDPI_IMAGES = YES;
     | // Sets the build or server directive COMBINE_HIDPI_IMAGES. Changing it affects the owning tool’s configuration.
 491 | 				INFOPLIST_FILE = Runner/Info.plist;
     | // Sets the build or server directive INFOPLIST_FILE. Changing it affects the owning tool’s configuration.
 492 | 				LD_RUNPATH_SEARCH_PATHS = (
     | // Sets the build or server directive LD_RUNPATH_SEARCH_PATHS. Changing it affects the owning tool’s configuration.
 493 | 					"$(inherited)",
     | // Sets the build or server directive "$(inherited)",. Changing it affects the owning tool’s configuration.
 494 | 					"@executable_path/../Frameworks",
     | // Sets the build or server directive "@executable_path/../Frameworks",. Changing it affects the owning tool’s configuration.
 495 | 				);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 496 | 				PROVISIONING_PROFILE_SPECIFIER = "";
     | // Sets the build or server directive PROVISIONING_PROFILE_SPECIFIER. Changing it affects the owning tool’s configuration.
 497 | 				SWIFT_VERSION = 5.0;
     | // Sets the build or server directive SWIFT_VERSION. Changing it affects the owning tool’s configuration.
 498 | 			};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 499 | 			name = Profile;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 500 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 501 | 		338D0CEB231458BD00FA5F75 /* Profile */ = {
     | // Sets the build or server directive 338D0CEB231458BD00FA5F75 /* Profile */. Changing it affects the owning tool’s configuration.
 502 | 			isa = XCBuildConfiguration;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 503 | 			buildSettings = {
     | // Sets the build or server directive buildSettings. Changing it affects the owning tool’s configuration.
 504 | 				CODE_SIGN_STYLE = Manual;
     | // Sets the build or server directive CODE_SIGN_STYLE. Changing it affects the owning tool’s configuration.
 505 | 				PRODUCT_NAME = "$(TARGET_NAME)";
     | // Sets the build or server directive PRODUCT_NAME. Changing it affects the owning tool’s configuration.
 506 | 			};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 507 | 			name = Profile;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 508 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 509 | 		33CC10F92044A3C60003C045 /* Debug */ = {
     | // Sets the build or server directive 33CC10F92044A3C60003C045 /* Debug */. Changing it affects the owning tool’s configuration.
 510 | 			isa = XCBuildConfiguration;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 511 | 			baseConfigurationReference = 9740EEB21CF90195004384FC /* Debug.xcconfig */;
     | // Sets the build or server directive baseConfigurationReference. Changing it affects the owning tool’s configuration.
 512 | 			buildSettings = {
     | // Sets the build or server directive buildSettings. Changing it affects the owning tool’s configuration.
 513 | 				ALWAYS_SEARCH_USER_PATHS = NO;
     | // Sets the build or server directive ALWAYS_SEARCH_USER_PATHS. Changing it affects the owning tool’s configuration.
 514 | 				ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS = YES;
     | // Sets the build or server directive ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS. Changing it affects the owning tool’s configuration.
 515 | 				CLANG_ANALYZER_NONNULL = YES;
     | // Sets the build or server directive CLANG_ANALYZER_NONNULL. Changing it affects the owning tool’s configuration.
 516 | 				CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION = YES_AGGRESSIVE;
     | // Sets the build or server directive CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION. Changing it affects the owning tool’s configuration.
 517 | 				CLANG_CXX_LANGUAGE_STANDARD = "gnu++14";
     | // Sets the build or server directive CLANG_CXX_LANGUAGE_STANDARD. Changing it affects the owning tool’s configuration.
 518 | 				CLANG_CXX_LIBRARY = "libc++";
     | // Sets the build or server directive CLANG_CXX_LIBRARY. Changing it affects the owning tool’s configuration.
 519 | 				CLANG_ENABLE_MODULES = YES;
     | // Sets the build or server directive CLANG_ENABLE_MODULES. Changing it affects the owning tool’s configuration.
 520 | 				CLANG_ENABLE_OBJC_ARC = YES;
     | // Sets the build or server directive CLANG_ENABLE_OBJC_ARC. Changing it affects the owning tool’s configuration.
 521 | 				CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING = YES;
     | // Sets the build or server directive CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING. Changing it affects the owning tool’s configuration.
 522 | 				CLANG_WARN_BOOL_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_BOOL_CONVERSION. Changing it affects the owning tool’s configuration.
 523 | 				CLANG_WARN_CONSTANT_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_CONSTANT_CONVERSION. Changing it affects the owning tool’s configuration.
 524 | 				CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS = YES;
     | // Sets the build or server directive CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS. Changing it affects the owning tool’s configuration.
 525 | 				CLANG_WARN_DIRECT_OBJC_ISA_USAGE = YES_ERROR;
     | // Sets the build or server directive CLANG_WARN_DIRECT_OBJC_ISA_USAGE. Changing it affects the owning tool’s configuration.
 526 | 				CLANG_WARN_DOCUMENTATION_COMMENTS = YES;
     | // Sets the build or server directive CLANG_WARN_DOCUMENTATION_COMMENTS. Changing it affects the owning tool’s configuration.
 527 | 				CLANG_WARN_EMPTY_BODY = YES;
     | // Sets the build or server directive CLANG_WARN_EMPTY_BODY. Changing it affects the owning tool’s configuration.
 528 | 				CLANG_WARN_ENUM_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_ENUM_CONVERSION. Changing it affects the owning tool’s configuration.
 529 | 				CLANG_WARN_INFINITE_RECURSION = YES;
     | // Sets the build or server directive CLANG_WARN_INFINITE_RECURSION. Changing it affects the owning tool’s configuration.
 530 | 				CLANG_WARN_INT_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_INT_CONVERSION. Changing it affects the owning tool’s configuration.
 531 | 				CLANG_WARN_NON_LITERAL_NULL_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_NON_LITERAL_NULL_CONVERSION. Changing it affects the owning tool’s configuration.
 532 | 				CLANG_WARN_OBJC_LITERAL_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_OBJC_LITERAL_CONVERSION. Changing it affects the owning tool’s configuration.
 533 | 				CLANG_WARN_OBJC_ROOT_CLASS = YES_ERROR;
     | // Sets the build or server directive CLANG_WARN_OBJC_ROOT_CLASS. Changing it affects the owning tool’s configuration.
 534 | 				CLANG_WARN_RANGE_LOOP_ANALYSIS = YES;
     | // Sets the build or server directive CLANG_WARN_RANGE_LOOP_ANALYSIS. Changing it affects the owning tool’s configuration.
 535 | 				CLANG_WARN_SUSPICIOUS_MOVE = YES;
     | // Sets the build or server directive CLANG_WARN_SUSPICIOUS_MOVE. Changing it affects the owning tool’s configuration.
 536 | 				CODE_SIGN_IDENTITY = "-";
     | // Sets the build or server directive CODE_SIGN_IDENTITY. Changing it affects the owning tool’s configuration.
 537 | 				COPY_PHASE_STRIP = NO;
     | // Sets the build or server directive COPY_PHASE_STRIP. Changing it affects the owning tool’s configuration.
 538 | 				DEAD_CODE_STRIPPING = YES;
     | // Sets the build or server directive DEAD_CODE_STRIPPING. Changing it affects the owning tool’s configuration.
 539 | 				DEBUG_INFORMATION_FORMAT = dwarf;
     | // Sets the build or server directive DEBUG_INFORMATION_FORMAT. Changing it affects the owning tool’s configuration.
 540 | 				ENABLE_STRICT_OBJC_MSGSEND = YES;
     | // Sets the build or server directive ENABLE_STRICT_OBJC_MSGSEND. Changing it affects the owning tool’s configuration.
 541 | 				ENABLE_TESTABILITY = YES;
     | // Sets the build or server directive ENABLE_TESTABILITY. Changing it affects the owning tool’s configuration.
 542 | 				ENABLE_USER_SCRIPT_SANDBOXING = NO;
     | // Sets the build or server directive ENABLE_USER_SCRIPT_SANDBOXING. Changing it affects the owning tool’s configuration.
 543 | 				GCC_C_LANGUAGE_STANDARD = gnu11;
     | // Sets the build or server directive GCC_C_LANGUAGE_STANDARD. Changing it affects the owning tool’s configuration.
 544 | 				GCC_DYNAMIC_NO_PIC = NO;
     | // Sets the build or server directive GCC_DYNAMIC_NO_PIC. Changing it affects the owning tool’s configuration.
 545 | 				GCC_NO_COMMON_BLOCKS = YES;
     | // Sets the build or server directive GCC_NO_COMMON_BLOCKS. Changing it affects the owning tool’s configuration.
 546 | 				GCC_OPTIMIZATION_LEVEL = 0;
     | // Sets the build or server directive GCC_OPTIMIZATION_LEVEL. Changing it affects the owning tool’s configuration.
 547 | 				GCC_PREPROCESSOR_DEFINITIONS = (
     | // Sets the build or server directive GCC_PREPROCESSOR_DEFINITIONS. Changing it affects the owning tool’s configuration.
 548 | 					"DEBUG=1",
     | // Sets the DEBUG object or request field to 1". A renamed wire key must match the code that reads it.
 549 | 					"$(inherited)",
     | // Sets the build or server directive "$(inherited)",. Changing it affects the owning tool’s configuration.
 550 | 				);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 551 | 				GCC_WARN_64_TO_32_BIT_CONVERSION = YES;
     | // Sets the build or server directive GCC_WARN_64_TO_32_BIT_CONVERSION. Changing it affects the owning tool’s configuration.
 552 | 				GCC_WARN_ABOUT_RETURN_TYPE = YES_ERROR;
     | // Sets the build or server directive GCC_WARN_ABOUT_RETURN_TYPE. Changing it affects the owning tool’s configuration.
 553 | 				GCC_WARN_UNINITIALIZED_AUTOS = YES_AGGRESSIVE;
     | // Sets the build or server directive GCC_WARN_UNINITIALIZED_AUTOS. Changing it affects the owning tool’s configuration.
 554 | 				GCC_WARN_UNUSED_FUNCTION = YES;
     | // Sets the build or server directive GCC_WARN_UNUSED_FUNCTION. Changing it affects the owning tool’s configuration.
 555 | 				GCC_WARN_UNUSED_VARIABLE = YES;
     | // Sets the build or server directive GCC_WARN_UNUSED_VARIABLE. Changing it affects the owning tool’s configuration.
 556 | 				MACOSX_DEPLOYMENT_TARGET = 12.0;
     | // Sets the build or server directive MACOSX_DEPLOYMENT_TARGET. Changing it affects the owning tool’s configuration.
 557 | 				MTL_ENABLE_DEBUG_INFO = YES;
     | // Sets the build or server directive MTL_ENABLE_DEBUG_INFO. Changing it affects the owning tool’s configuration.
 558 | 				ONLY_ACTIVE_ARCH = YES;
     | // Sets the build or server directive ONLY_ACTIVE_ARCH. Changing it affects the owning tool’s configuration.
 559 | 				SDKROOT = macosx;
     | // Sets the build or server directive SDKROOT. Changing it affects the owning tool’s configuration.
 560 | 				SWIFT_ACTIVE_COMPILATION_CONDITIONS = DEBUG;
     | // Sets the build or server directive SWIFT_ACTIVE_COMPILATION_CONDITIONS. Changing it affects the owning tool’s configuration.
 561 | 				SWIFT_OPTIMIZATION_LEVEL = "-Onone";
     | // Sets the build or server directive SWIFT_OPTIMIZATION_LEVEL. Changing it affects the owning tool’s configuration.
 562 | 			};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 563 | 			name = Debug;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 564 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 565 | 		33CC10FA2044A3C60003C045 /* Release */ = {
     | // Sets the build or server directive 33CC10FA2044A3C60003C045 /* Release */. Changing it affects the owning tool’s configuration.
 566 | 			isa = XCBuildConfiguration;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 567 | 			baseConfigurationReference = 7AFA3C8E1D35360C0083082E /* Release.xcconfig */;
     | // Sets the build or server directive baseConfigurationReference. Changing it affects the owning tool’s configuration.
 568 | 			buildSettings = {
     | // Sets the build or server directive buildSettings. Changing it affects the owning tool’s configuration.
 569 | 				ALWAYS_SEARCH_USER_PATHS = NO;
     | // Sets the build or server directive ALWAYS_SEARCH_USER_PATHS. Changing it affects the owning tool’s configuration.
 570 | 				ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS = YES;
     | // Sets the build or server directive ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS. Changing it affects the owning tool’s configuration.
 571 | 				CLANG_ANALYZER_NONNULL = YES;
     | // Sets the build or server directive CLANG_ANALYZER_NONNULL. Changing it affects the owning tool’s configuration.
 572 | 				CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION = YES_AGGRESSIVE;
     | // Sets the build or server directive CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION. Changing it affects the owning tool’s configuration.
 573 | 				CLANG_CXX_LANGUAGE_STANDARD = "gnu++14";
     | // Sets the build or server directive CLANG_CXX_LANGUAGE_STANDARD. Changing it affects the owning tool’s configuration.
 574 | 				CLANG_CXX_LIBRARY = "libc++";
     | // Sets the build or server directive CLANG_CXX_LIBRARY. Changing it affects the owning tool’s configuration.
 575 | 				CLANG_ENABLE_MODULES = YES;
     | // Sets the build or server directive CLANG_ENABLE_MODULES. Changing it affects the owning tool’s configuration.
 576 | 				CLANG_ENABLE_OBJC_ARC = YES;
     | // Sets the build or server directive CLANG_ENABLE_OBJC_ARC. Changing it affects the owning tool’s configuration.
 577 | 				CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING = YES;
     | // Sets the build or server directive CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING. Changing it affects the owning tool’s configuration.
 578 | 				CLANG_WARN_BOOL_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_BOOL_CONVERSION. Changing it affects the owning tool’s configuration.
 579 | 				CLANG_WARN_CONSTANT_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_CONSTANT_CONVERSION. Changing it affects the owning tool’s configuration.
 580 | 				CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS = YES;
     | // Sets the build or server directive CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS. Changing it affects the owning tool’s configuration.
 581 | 				CLANG_WARN_DIRECT_OBJC_ISA_USAGE = YES_ERROR;
     | // Sets the build or server directive CLANG_WARN_DIRECT_OBJC_ISA_USAGE. Changing it affects the owning tool’s configuration.
 582 | 				CLANG_WARN_DOCUMENTATION_COMMENTS = YES;
     | // Sets the build or server directive CLANG_WARN_DOCUMENTATION_COMMENTS. Changing it affects the owning tool’s configuration.
 583 | 				CLANG_WARN_EMPTY_BODY = YES;
     | // Sets the build or server directive CLANG_WARN_EMPTY_BODY. Changing it affects the owning tool’s configuration.
 584 | 				CLANG_WARN_ENUM_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_ENUM_CONVERSION. Changing it affects the owning tool’s configuration.
 585 | 				CLANG_WARN_INFINITE_RECURSION = YES;
     | // Sets the build or server directive CLANG_WARN_INFINITE_RECURSION. Changing it affects the owning tool’s configuration.
 586 | 				CLANG_WARN_INT_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_INT_CONVERSION. Changing it affects the owning tool’s configuration.
 587 | 				CLANG_WARN_NON_LITERAL_NULL_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_NON_LITERAL_NULL_CONVERSION. Changing it affects the owning tool’s configuration.
 588 | 				CLANG_WARN_OBJC_LITERAL_CONVERSION = YES;
     | // Sets the build or server directive CLANG_WARN_OBJC_LITERAL_CONVERSION. Changing it affects the owning tool’s configuration.
 589 | 				CLANG_WARN_OBJC_ROOT_CLASS = YES_ERROR;
     | // Sets the build or server directive CLANG_WARN_OBJC_ROOT_CLASS. Changing it affects the owning tool’s configuration.
 590 | 				CLANG_WARN_RANGE_LOOP_ANALYSIS = YES;
     | // Sets the build or server directive CLANG_WARN_RANGE_LOOP_ANALYSIS. Changing it affects the owning tool’s configuration.
 591 | 				CLANG_WARN_SUSPICIOUS_MOVE = YES;
     | // Sets the build or server directive CLANG_WARN_SUSPICIOUS_MOVE. Changing it affects the owning tool’s configuration.
 592 | 				CODE_SIGN_IDENTITY = "-";
     | // Sets the build or server directive CODE_SIGN_IDENTITY. Changing it affects the owning tool’s configuration.
 593 | 				COPY_PHASE_STRIP = NO;
     | // Sets the build or server directive COPY_PHASE_STRIP. Changing it affects the owning tool’s configuration.
 594 | 				DEAD_CODE_STRIPPING = YES;
     | // Sets the build or server directive DEAD_CODE_STRIPPING. Changing it affects the owning tool’s configuration.
 595 | 				DEBUG_INFORMATION_FORMAT = "dwarf-with-dsym";
     | // Sets the build or server directive DEBUG_INFORMATION_FORMAT. Changing it affects the owning tool’s configuration.
 596 | 				ENABLE_NS_ASSERTIONS = NO;
     | // Sets the build or server directive ENABLE_NS_ASSERTIONS. Changing it affects the owning tool’s configuration.
 597 | 				ENABLE_STRICT_OBJC_MSGSEND = YES;
     | // Sets the build or server directive ENABLE_STRICT_OBJC_MSGSEND. Changing it affects the owning tool’s configuration.
 598 | 				ENABLE_USER_SCRIPT_SANDBOXING = NO;
     | // Sets the build or server directive ENABLE_USER_SCRIPT_SANDBOXING. Changing it affects the owning tool’s configuration.
 599 | 				GCC_C_LANGUAGE_STANDARD = gnu11;
     | // Sets the build or server directive GCC_C_LANGUAGE_STANDARD. Changing it affects the owning tool’s configuration.
 600 | 				GCC_NO_COMMON_BLOCKS = YES;
     | // Sets the build or server directive GCC_NO_COMMON_BLOCKS. Changing it affects the owning tool’s configuration.
 601 | 				GCC_WARN_64_TO_32_BIT_CONVERSION = YES;
     | // Sets the build or server directive GCC_WARN_64_TO_32_BIT_CONVERSION. Changing it affects the owning tool’s configuration.
 602 | 				GCC_WARN_ABOUT_RETURN_TYPE = YES_ERROR;
     | // Sets the build or server directive GCC_WARN_ABOUT_RETURN_TYPE. Changing it affects the owning tool’s configuration.
 603 | 				GCC_WARN_UNINITIALIZED_AUTOS = YES_AGGRESSIVE;
     | // Sets the build or server directive GCC_WARN_UNINITIALIZED_AUTOS. Changing it affects the owning tool’s configuration.
 604 | 				GCC_WARN_UNUSED_FUNCTION = YES;
     | // Sets the build or server directive GCC_WARN_UNUSED_FUNCTION. Changing it affects the owning tool’s configuration.
 605 | 				GCC_WARN_UNUSED_VARIABLE = YES;
     | // Sets the build or server directive GCC_WARN_UNUSED_VARIABLE. Changing it affects the owning tool’s configuration.
 606 | 				MACOSX_DEPLOYMENT_TARGET = 12.0;
     | // Sets the build or server directive MACOSX_DEPLOYMENT_TARGET. Changing it affects the owning tool’s configuration.
 607 | 				MTL_ENABLE_DEBUG_INFO = NO;
     | // Sets the build or server directive MTL_ENABLE_DEBUG_INFO. Changing it affects the owning tool’s configuration.
 608 | 				SDKROOT = macosx;
     | // Sets the build or server directive SDKROOT. Changing it affects the owning tool’s configuration.
 609 | 				SWIFT_COMPILATION_MODE = wholemodule;
     | // Sets the build or server directive SWIFT_COMPILATION_MODE. Changing it affects the owning tool’s configuration.
 610 | 				SWIFT_OPTIMIZATION_LEVEL = "-O";
     | // Sets the build or server directive SWIFT_OPTIMIZATION_LEVEL. Changing it affects the owning tool’s configuration.
 611 | 			};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 612 | 			name = Release;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 613 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 614 | 		33CC10FC2044A3C60003C045 /* Debug */ = {
     | // Sets the build or server directive 33CC10FC2044A3C60003C045 /* Debug */. Changing it affects the owning tool’s configuration.
 615 | 			isa = XCBuildConfiguration;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 616 | 			baseConfigurationReference = 33E5194F232828860026EE4D /* AppInfo.xcconfig */;
     | // Sets the build or server directive baseConfigurationReference. Changing it affects the owning tool’s configuration.
 617 | 			buildSettings = {
     | // Sets the build or server directive buildSettings. Changing it affects the owning tool’s configuration.
 618 | 				ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
     | // Sets the build or server directive ASSETCATALOG_COMPILER_APPICON_NAME. Changing it affects the owning tool’s configuration.
 619 | 				CLANG_ENABLE_MODULES = YES;
     | // Sets the build or server directive CLANG_ENABLE_MODULES. Changing it affects the owning tool’s configuration.
 620 | 				CODE_SIGN_ENTITLEMENTS = Runner/DebugProfile.entitlements;
     | // Sets the build or server directive CODE_SIGN_ENTITLEMENTS. Changing it affects the owning tool’s configuration.
 621 | 				CODE_SIGN_STYLE = Automatic;
     | // Sets the build or server directive CODE_SIGN_STYLE. Changing it affects the owning tool’s configuration.
 622 | 				COMBINE_HIDPI_IMAGES = YES;
     | // Sets the build or server directive COMBINE_HIDPI_IMAGES. Changing it affects the owning tool’s configuration.
 623 | 				INFOPLIST_FILE = Runner/Info.plist;
     | // Sets the build or server directive INFOPLIST_FILE. Changing it affects the owning tool’s configuration.
 624 | 				LD_RUNPATH_SEARCH_PATHS = (
     | // Sets the build or server directive LD_RUNPATH_SEARCH_PATHS. Changing it affects the owning tool’s configuration.
 625 | 					"$(inherited)",
     | // Sets the build or server directive "$(inherited)",. Changing it affects the owning tool’s configuration.
 626 | 					"@executable_path/../Frameworks",
     | // Sets the build or server directive "@executable_path/../Frameworks",. Changing it affects the owning tool’s configuration.
 627 | 				);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 628 | 				PROVISIONING_PROFILE_SPECIFIER = "";
     | // Sets the build or server directive PROVISIONING_PROFILE_SPECIFIER. Changing it affects the owning tool’s configuration.
 629 | 				SWIFT_OPTIMIZATION_LEVEL = "-Onone";
     | // Sets the build or server directive SWIFT_OPTIMIZATION_LEVEL. Changing it affects the owning tool’s configuration.
 630 | 				SWIFT_VERSION = 5.0;
     | // Sets the build or server directive SWIFT_VERSION. Changing it affects the owning tool’s configuration.
 631 | 			};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 632 | 			name = Debug;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 633 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 634 | 		33CC10FD2044A3C60003C045 /* Release */ = {
     | // Sets the build or server directive 33CC10FD2044A3C60003C045 /* Release */. Changing it affects the owning tool’s configuration.
 635 | 			isa = XCBuildConfiguration;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 636 | 			baseConfigurationReference = 33E5194F232828860026EE4D /* AppInfo.xcconfig */;
     | // Sets the build or server directive baseConfigurationReference. Changing it affects the owning tool’s configuration.
 637 | 			buildSettings = {
     | // Sets the build or server directive buildSettings. Changing it affects the owning tool’s configuration.
 638 | 				ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
     | // Sets the build or server directive ASSETCATALOG_COMPILER_APPICON_NAME. Changing it affects the owning tool’s configuration.
 639 | 				CLANG_ENABLE_MODULES = YES;
     | // Sets the build or server directive CLANG_ENABLE_MODULES. Changing it affects the owning tool’s configuration.
 640 | 				CODE_SIGN_ENTITLEMENTS = Runner/Release.entitlements;
     | // Sets the build or server directive CODE_SIGN_ENTITLEMENTS. Changing it affects the owning tool’s configuration.
 641 | 				CODE_SIGN_STYLE = Automatic;
     | // Sets the build or server directive CODE_SIGN_STYLE. Changing it affects the owning tool’s configuration.
 642 | 				COMBINE_HIDPI_IMAGES = YES;
     | // Sets the build or server directive COMBINE_HIDPI_IMAGES. Changing it affects the owning tool’s configuration.
 643 | 				INFOPLIST_FILE = Runner/Info.plist;
     | // Sets the build or server directive INFOPLIST_FILE. Changing it affects the owning tool’s configuration.
 644 | 				LD_RUNPATH_SEARCH_PATHS = (
     | // Sets the build or server directive LD_RUNPATH_SEARCH_PATHS. Changing it affects the owning tool’s configuration.
 645 | 					"$(inherited)",
     | // Sets the build or server directive "$(inherited)",. Changing it affects the owning tool’s configuration.
 646 | 					"@executable_path/../Frameworks",
     | // Sets the build or server directive "@executable_path/../Frameworks",. Changing it affects the owning tool’s configuration.
 647 | 				);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 648 | 				PROVISIONING_PROFILE_SPECIFIER = "";
     | // Sets the build or server directive PROVISIONING_PROFILE_SPECIFIER. Changing it affects the owning tool’s configuration.
 649 | 				SWIFT_VERSION = 5.0;
     | // Sets the build or server directive SWIFT_VERSION. Changing it affects the owning tool’s configuration.
 650 | 			};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 651 | 			name = Release;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 652 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 653 | 		33CC111C2044C6BA0003C045 /* Debug */ = {
     | // Sets the build or server directive 33CC111C2044C6BA0003C045 /* Debug */. Changing it affects the owning tool’s configuration.
 654 | 			isa = XCBuildConfiguration;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 655 | 			buildSettings = {
     | // Sets the build or server directive buildSettings. Changing it affects the owning tool’s configuration.
 656 | 				CODE_SIGN_STYLE = Manual;
     | // Sets the build or server directive CODE_SIGN_STYLE. Changing it affects the owning tool’s configuration.
 657 | 				PRODUCT_NAME = "$(TARGET_NAME)";
     | // Sets the build or server directive PRODUCT_NAME. Changing it affects the owning tool’s configuration.
 658 | 			};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 659 | 			name = Debug;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 660 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 661 | 		33CC111D2044C6BA0003C045 /* Release */ = {
     | // Sets the build or server directive 33CC111D2044C6BA0003C045 /* Release */. Changing it affects the owning tool’s configuration.
 662 | 			isa = XCBuildConfiguration;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 663 | 			buildSettings = {
     | // Sets the build or server directive buildSettings. Changing it affects the owning tool’s configuration.
 664 | 				CODE_SIGN_STYLE = Automatic;
     | // Sets the build or server directive CODE_SIGN_STYLE. Changing it affects the owning tool’s configuration.
 665 | 				PRODUCT_NAME = "$(TARGET_NAME)";
     | // Sets the build or server directive PRODUCT_NAME. Changing it affects the owning tool’s configuration.
 666 | 			};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 667 | 			name = Release;
     | // Sets the build or server directive name. Changing it affects the owning tool’s configuration.
 668 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 669 | /* End XCBuildConfiguration section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 670 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 671 | /* Begin XCConfigurationList section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 672 | 		331C80DE294CF71000263BE5 /* Build configuration list for PBXNativeTarget "RunnerTests" */ = {
     | // Sets the build or server directive 331C80DE294CF71000263BE5 /* Build configuration list for PBXNativeTarget "RunnerTests" */. Changing it affects the owning tool’s configuration.
 673 | 			isa = XCConfigurationList;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 674 | 			buildConfigurations = (
     | // Sets the build or server directive buildConfigurations. Changing it affects the owning tool’s configuration.
 675 | 				331C80DB294CF71000263BE5 /* Debug */,
     | // Sets the build or server directive 331C80DB294CF71000263BE5 /* Debug */,. Changing it affects the owning tool’s configuration.
 676 | 				331C80DC294CF71000263BE5 /* Release */,
     | // Sets the build or server directive 331C80DC294CF71000263BE5 /* Release */,. Changing it affects the owning tool’s configuration.
 677 | 				331C80DD294CF71000263BE5 /* Profile */,
     | // Sets the build or server directive 331C80DD294CF71000263BE5 /* Profile */,. Changing it affects the owning tool’s configuration.
 678 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 679 | 			defaultConfigurationIsVisible = 0;
     | // Sets the build or server directive defaultConfigurationIsVisible. Changing it affects the owning tool’s configuration.
 680 | 			defaultConfigurationName = Release;
     | // Sets the build or server directive defaultConfigurationName. Changing it affects the owning tool’s configuration.
 681 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 682 | 		33CC10E82044A3C60003C045 /* Build configuration list for PBXProject "Runner" */ = {
     | // Sets the build or server directive 33CC10E82044A3C60003C045 /* Build configuration list for PBXProject "Runner" */. Changing it affects the owning tool’s configuration.
 683 | 			isa = XCConfigurationList;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 684 | 			buildConfigurations = (
     | // Sets the build or server directive buildConfigurations. Changing it affects the owning tool’s configuration.
 685 | 				33CC10F92044A3C60003C045 /* Debug */,
     | // Sets the build or server directive 33CC10F92044A3C60003C045 /* Debug */,. Changing it affects the owning tool’s configuration.
 686 | 				33CC10FA2044A3C60003C045 /* Release */,
     | // Sets the build or server directive 33CC10FA2044A3C60003C045 /* Release */,. Changing it affects the owning tool’s configuration.
 687 | 				338D0CE9231458BD00FA5F75 /* Profile */,
     | // Sets the build or server directive 338D0CE9231458BD00FA5F75 /* Profile */,. Changing it affects the owning tool’s configuration.
 688 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 689 | 			defaultConfigurationIsVisible = 0;
     | // Sets the build or server directive defaultConfigurationIsVisible. Changing it affects the owning tool’s configuration.
 690 | 			defaultConfigurationName = Release;
     | // Sets the build or server directive defaultConfigurationName. Changing it affects the owning tool’s configuration.
 691 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 692 | 		33CC10FB2044A3C60003C045 /* Build configuration list for PBXNativeTarget "Runner" */ = {
     | // Sets the build or server directive 33CC10FB2044A3C60003C045 /* Build configuration list for PBXNativeTarget "Runner" */. Changing it affects the owning tool’s configuration.
 693 | 			isa = XCConfigurationList;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 694 | 			buildConfigurations = (
     | // Sets the build or server directive buildConfigurations. Changing it affects the owning tool’s configuration.
 695 | 				33CC10FC2044A3C60003C045 /* Debug */,
     | // Sets the build or server directive 33CC10FC2044A3C60003C045 /* Debug */,. Changing it affects the owning tool’s configuration.
 696 | 				33CC10FD2044A3C60003C045 /* Release */,
     | // Sets the build or server directive 33CC10FD2044A3C60003C045 /* Release */,. Changing it affects the owning tool’s configuration.
 697 | 				338D0CEA231458BD00FA5F75 /* Profile */,
     | // Sets the build or server directive 338D0CEA231458BD00FA5F75 /* Profile */,. Changing it affects the owning tool’s configuration.
 698 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 699 | 			defaultConfigurationIsVisible = 0;
     | // Sets the build or server directive defaultConfigurationIsVisible. Changing it affects the owning tool’s configuration.
 700 | 			defaultConfigurationName = Release;
     | // Sets the build or server directive defaultConfigurationName. Changing it affects the owning tool’s configuration.
 701 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 702 | 		33CC111B2044C6BA0003C045 /* Build configuration list for PBXAggregateTarget "Flutter Assemble" */ = {
     | // Sets the build or server directive 33CC111B2044C6BA0003C045 /* Build configuration list for PBXAggregateTarget "Flutter Assemble" */. Changing it affects the owning tool’s configuration.
 703 | 			isa = XCConfigurationList;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 704 | 			buildConfigurations = (
     | // Sets the build or server directive buildConfigurations. Changing it affects the owning tool’s configuration.
 705 | 				33CC111C2044C6BA0003C045 /* Debug */,
     | // Sets the build or server directive 33CC111C2044C6BA0003C045 /* Debug */,. Changing it affects the owning tool’s configuration.
 706 | 				33CC111D2044C6BA0003C045 /* Release */,
     | // Sets the build or server directive 33CC111D2044C6BA0003C045 /* Release */,. Changing it affects the owning tool’s configuration.
 707 | 				338D0CEB231458BD00FA5F75 /* Profile */,
     | // Sets the build or server directive 338D0CEB231458BD00FA5F75 /* Profile */,. Changing it affects the owning tool’s configuration.
 708 | 			);
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 709 | 			defaultConfigurationIsVisible = 0;
     | // Sets the build or server directive defaultConfigurationIsVisible. Changing it affects the owning tool’s configuration.
 710 | 			defaultConfigurationName = Release;
     | // Sets the build or server directive defaultConfigurationName. Changing it affects the owning tool’s configuration.
 711 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 712 | /* End XCConfigurationList section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 713 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 714 | /* Begin XCLocalSwiftPackageReference section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 715 | 		781AD8BC2B33823900A9FFBB /* XCLocalSwiftPackageReference "Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage" */ = {
     | // Sets the build or server directive 781AD8BC2B33823900A9FFBB /* XCLocalSwiftPackageReference "Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage" */. Changing it affects the owning tool’s configuration.
 716 | 			isa = XCLocalSwiftPackageReference;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 717 | 			relativePath = Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage;
     | // Sets the build or server directive relativePath. Changing it affects the owning tool’s configuration.
 718 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 719 | /* End XCLocalSwiftPackageReference section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 720 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 721 | /* Begin XCSwiftPackageProductDependency section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 722 | 		78A3181F2AECB46A00862997 /* FlutterGeneratedPluginSwiftPackage */ = {
     | // Sets the build or server directive 78A3181F2AECB46A00862997 /* FlutterGeneratedPluginSwiftPackage */. Changing it affects the owning tool’s configuration.
 723 | 			isa = XCSwiftPackageProductDependency;
     | // Sets the build or server directive isa. Changing it affects the owning tool’s configuration.
 724 | 			productName = FlutterGeneratedPluginSwiftPackage;
     | // Sets the build or server directive productName. Changing it affects the owning tool’s configuration.
 725 | 		};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 726 | /* End XCSwiftPackageProductDependency section */
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 727 | 	};
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 728 | 	rootObject = 33CC10E52044A3C60003C045 /* Project object */;
     | // Sets the build or server directive rootObject. Changing it affects the owning tool’s configuration.
 729 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
