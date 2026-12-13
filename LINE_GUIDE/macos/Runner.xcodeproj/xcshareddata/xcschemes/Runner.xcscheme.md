# macos/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/macos/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme)

117 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | <?xml version="1.0" encoding="UTF-8"?>
     | // Provides XML/HTML document metadata, a comment marker or a declaration. Keep required header syntax intact.
   2 | <Scheme
     | // Defines the Scheme element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   3 |    LastUpgradeVersion = "1510"
     | // Updates LastUpgradeVersion using "1510". Later reads see this changed value.
   4 |    version = "1.3">
     | // version identifies the release; dependency versions affect the code or SDKs that can be used.
   5 |    <BuildAction
     | // Defines the BuildAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   6 |       parallelizeBuildables = "YES"
     | // Updates parallelizeBuildables using "YES". Later reads see this changed value.
   7 |       buildImplicitDependencies = "YES">
     | // Updates buildImplicitDependencies using "YES">. Later reads see this changed value.
   8 |       <PreActions>
     | // Defines the PreActions element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   9 |          <ExecutionAction
     | // Defines the ExecutionAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  10 |             ActionType = "Xcode.IDEStandardExecutionActionsCore.ExecutionActionType.ShellScriptAction">
     | // Updates ActionType using "Xcode.IDEStandardExecutionActionsCore.ExecutionActionType.ShellScriptAction">. Later reads see this changed value.
  11 |             <ActionContent
     | // Defines the ActionContent element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  12 |                title = "Run Prepare Flutter Framework Script"
     | // Updates title using "Run Prepare Flutter Framework Script". Later reads see this changed value.
  13 |                scriptText = "&quot;$FLUTTER_ROOT&quot;/packages/flutter_tools/bin/macos_assemble.sh prepare&#10;">
     | // Updates scriptText using "&quot;$FLUTTER_ROOT&quot;/packages/flutter_tools/bin/macos_assemble.sh prepare&#10;">. Later reads see this changed value.
  14 |                <EnvironmentBuildable>
     | // Defines the EnvironmentBuildable element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  15 |                   <BuildableReference
     | // Defines the BuildableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  16 |                      BuildableIdentifier = "primary"
     | // Updates BuildableIdentifier using "primary". Later reads see this changed value.
  17 |                      BlueprintIdentifier = "33CC10EC2044A3C60003C045"
     | // Updates BlueprintIdentifier using "33CC10EC2044A3C60003C045". Later reads see this changed value.
  18 |                      BuildableName = "jastipgo.app"
     | // Updates BuildableName using "jastipgo.app". Later reads see this changed value.
  19 |                      BlueprintName = "Runner"
     | // Updates BlueprintName using "Runner". Later reads see this changed value.
  20 |                      ReferencedContainer = "container:Runner.xcodeproj">
     | // Updates ReferencedContainer using "container:Runner.xcodeproj">. Later reads see this changed value.
  21 |                   </BuildableReference>
     | // Closes the BuildableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  22 |                </EnvironmentBuildable>
     | // Closes the EnvironmentBuildable element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  23 |             </ActionContent>
     | // Closes the ActionContent element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  24 |          </ExecutionAction>
     | // Closes the ExecutionAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  25 |       </PreActions>
     | // Closes the PreActions element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  26 |       <BuildActionEntries>
     | // Defines the BuildActionEntries element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  27 |          <BuildActionEntry
     | // Defines the BuildActionEntry element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  28 |             buildForTesting = "YES"
     | // Updates buildForTesting using "YES". Later reads see this changed value.
  29 |             buildForRunning = "YES"
     | // Updates buildForRunning using "YES". Later reads see this changed value.
  30 |             buildForProfiling = "YES"
     | // Updates buildForProfiling using "YES". Later reads see this changed value.
  31 |             buildForArchiving = "YES"
     | // Updates buildForArchiving using "YES". Later reads see this changed value.
  32 |             buildForAnalyzing = "YES">
     | // Updates buildForAnalyzing using "YES">. Later reads see this changed value.
  33 |             <BuildableReference
     | // Defines the BuildableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  34 |                BuildableIdentifier = "primary"
     | // Updates BuildableIdentifier using "primary". Later reads see this changed value.
  35 |                BlueprintIdentifier = "33CC10EC2044A3C60003C045"
     | // Updates BlueprintIdentifier using "33CC10EC2044A3C60003C045". Later reads see this changed value.
  36 |                BuildableName = "jastipgo.app"
     | // Updates BuildableName using "jastipgo.app". Later reads see this changed value.
  37 |                BlueprintName = "Runner"
     | // Updates BlueprintName using "Runner". Later reads see this changed value.
  38 |                ReferencedContainer = "container:Runner.xcodeproj">
     | // Updates ReferencedContainer using "container:Runner.xcodeproj">. Later reads see this changed value.
  39 |             </BuildableReference>
     | // Closes the BuildableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  40 |          </BuildActionEntry>
     | // Closes the BuildActionEntry element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  41 |       </BuildActionEntries>
     | // Closes the BuildActionEntries element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  42 |    </BuildAction>
     | // Closes the BuildAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  43 |    <TestAction
     | // Defines the TestAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  44 |       buildConfiguration = "Debug"
     | // Updates buildConfiguration using "Debug". Later reads see this changed value.
  45 |       selectedDebuggerIdentifier = "Xcode.DebuggerFoundation.Debugger.LLDB"
     | // Updates selectedDebuggerIdentifier using "Xcode.DebuggerFoundation.Debugger.LLDB". Later reads see this changed value.
  46 |       selectedLauncherIdentifier = "Xcode.DebuggerFoundation.Launcher.LLDB"
     | // Updates selectedLauncherIdentifier using "Xcode.DebuggerFoundation.Launcher.LLDB". Later reads see this changed value.
  47 |       shouldUseLaunchSchemeArgsEnv = "YES">
     | // Updates shouldUseLaunchSchemeArgsEnv using "YES">. Later reads see this changed value.
  48 |       <MacroExpansion>
     | // Defines the MacroExpansion element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  49 |          <BuildableReference
     | // Defines the BuildableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  50 |             BuildableIdentifier = "primary"
     | // Updates BuildableIdentifier using "primary". Later reads see this changed value.
  51 |             BlueprintIdentifier = "33CC10EC2044A3C60003C045"
     | // Updates BlueprintIdentifier using "33CC10EC2044A3C60003C045". Later reads see this changed value.
  52 |             BuildableName = "jastipgo.app"
     | // Updates BuildableName using "jastipgo.app". Later reads see this changed value.
  53 |             BlueprintName = "Runner"
     | // Updates BlueprintName using "Runner". Later reads see this changed value.
  54 |             ReferencedContainer = "container:Runner.xcodeproj">
     | // Updates ReferencedContainer using "container:Runner.xcodeproj">. Later reads see this changed value.
  55 |          </BuildableReference>
     | // Closes the BuildableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  56 |       </MacroExpansion>
     | // Closes the MacroExpansion element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  57 |       <Testables>
     | // Defines the Testables element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  58 |          <TestableReference
     | // Defines the TestableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  59 |             skipped = "NO"
     | // Updates skipped using "NO". Later reads see this changed value.
  60 |             parallelizable = "YES">
     | // Updates parallelizable using "YES">. Later reads see this changed value.
  61 |             <BuildableReference
     | // Defines the BuildableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  62 |                BuildableIdentifier = "primary"
     | // Updates BuildableIdentifier using "primary". Later reads see this changed value.
  63 |                BlueprintIdentifier = "331C80D4294CF70F00263BE5"
     | // Updates BlueprintIdentifier using "331C80D4294CF70F00263BE5". Later reads see this changed value.
  64 |                BuildableName = "RunnerTests.xctest"
     | // Updates BuildableName using "RunnerTests.xctest". Later reads see this changed value.
  65 |                BlueprintName = "RunnerTests"
     | // Updates BlueprintName using "RunnerTests". Later reads see this changed value.
  66 |                ReferencedContainer = "container:Runner.xcodeproj">
     | // Updates ReferencedContainer using "container:Runner.xcodeproj">. Later reads see this changed value.
  67 |             </BuildableReference>
     | // Closes the BuildableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  68 |          </TestableReference>
     | // Closes the TestableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  69 |       </Testables>
     | // Closes the Testables element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  70 |    </TestAction>
     | // Closes the TestAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  71 |    <LaunchAction
     | // Defines the LaunchAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  72 |       buildConfiguration = "Debug"
     | // Updates buildConfiguration using "Debug". Later reads see this changed value.
  73 |       selectedDebuggerIdentifier = "Xcode.DebuggerFoundation.Debugger.LLDB"
     | // Updates selectedDebuggerIdentifier using "Xcode.DebuggerFoundation.Debugger.LLDB". Later reads see this changed value.
  74 |       selectedLauncherIdentifier = "Xcode.DebuggerFoundation.Launcher.LLDB"
     | // Updates selectedLauncherIdentifier using "Xcode.DebuggerFoundation.Launcher.LLDB". Later reads see this changed value.
  75 |       launchStyle = "0"
     | // Updates launchStyle using "0". Later reads see this changed value.
  76 |       useCustomWorkingDirectory = "NO"
     | // Updates useCustomWorkingDirectory using "NO". Later reads see this changed value.
  77 |       ignoresPersistentStateOnLaunch = "NO"
     | // Updates ignoresPersistentStateOnLaunch using "NO". Later reads see this changed value.
  78 |       debugDocumentVersioning = "YES"
     | // Updates debugDocumentVersioning using "YES". Later reads see this changed value.
  79 |       debugServiceExtension = "internal"
     | // Updates debugServiceExtension using "internal". Later reads see this changed value.
  80 |       enableGPUValidationMode = "1"
     | // Updates enableGPUValidationMode using "1". Later reads see this changed value.
  81 |       allowLocationSimulation = "YES">
     | // Updates allowLocationSimulation using "YES">. Later reads see this changed value.
  82 |       <BuildableProductRunnable
     | // Defines the BuildableProductRunnable element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  83 |          runnableDebuggingMode = "0">
     | // Updates runnableDebuggingMode using "0">. Later reads see this changed value.
  84 |          <BuildableReference
     | // Defines the BuildableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  85 |             BuildableIdentifier = "primary"
     | // Updates BuildableIdentifier using "primary". Later reads see this changed value.
  86 |             BlueprintIdentifier = "33CC10EC2044A3C60003C045"
     | // Updates BlueprintIdentifier using "33CC10EC2044A3C60003C045". Later reads see this changed value.
  87 |             BuildableName = "jastipgo.app"
     | // Updates BuildableName using "jastipgo.app". Later reads see this changed value.
  88 |             BlueprintName = "Runner"
     | // Updates BlueprintName using "Runner". Later reads see this changed value.
  89 |             ReferencedContainer = "container:Runner.xcodeproj">
     | // Updates ReferencedContainer using "container:Runner.xcodeproj">. Later reads see this changed value.
  90 |          </BuildableReference>
     | // Closes the BuildableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  91 |       </BuildableProductRunnable>
     | // Closes the BuildableProductRunnable element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  92 |    </LaunchAction>
     | // Closes the LaunchAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  93 |    <ProfileAction
     | // Defines the ProfileAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  94 |       buildConfiguration = "Profile"
     | // Updates buildConfiguration using "Profile". Later reads see this changed value.
  95 |       shouldUseLaunchSchemeArgsEnv = "YES"
     | // Updates shouldUseLaunchSchemeArgsEnv using "YES". Later reads see this changed value.
  96 |       savedToolIdentifier = ""
     | // Updates savedToolIdentifier using "". Later reads see this changed value.
  97 |       useCustomWorkingDirectory = "NO"
     | // Updates useCustomWorkingDirectory using "NO". Later reads see this changed value.
  98 |       debugDocumentVersioning = "YES">
     | // Updates debugDocumentVersioning using "YES">. Later reads see this changed value.
  99 |       <BuildableProductRunnable
     | // Defines the BuildableProductRunnable element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 100 |          runnableDebuggingMode = "0">
     | // Updates runnableDebuggingMode using "0">. Later reads see this changed value.
 101 |          <BuildableReference
     | // Defines the BuildableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 102 |             BuildableIdentifier = "primary"
     | // Updates BuildableIdentifier using "primary". Later reads see this changed value.
 103 |             BlueprintIdentifier = "33CC10EC2044A3C60003C045"
     | // Updates BlueprintIdentifier using "33CC10EC2044A3C60003C045". Later reads see this changed value.
 104 |             BuildableName = "jastipgo.app"
     | // Updates BuildableName using "jastipgo.app". Later reads see this changed value.
 105 |             BlueprintName = "Runner"
     | // Updates BlueprintName using "Runner". Later reads see this changed value.
 106 |             ReferencedContainer = "container:Runner.xcodeproj">
     | // Updates ReferencedContainer using "container:Runner.xcodeproj">. Later reads see this changed value.
 107 |          </BuildableReference>
     | // Closes the BuildableReference element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 108 |       </BuildableProductRunnable>
     | // Closes the BuildableProductRunnable element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 109 |    </ProfileAction>
     | // Closes the ProfileAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 110 |    <AnalyzeAction
     | // Defines the AnalyzeAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 111 |       buildConfiguration = "Debug">
     | // Updates buildConfiguration using "Debug">. Later reads see this changed value.
 112 |    </AnalyzeAction>
     | // Closes the AnalyzeAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 113 |    <ArchiveAction
     | // Defines the ArchiveAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 114 |       buildConfiguration = "Release"
     | // Updates buildConfiguration using "Release". Later reads see this changed value.
 115 |       revealArchiveInOrganizer = "YES">
     | // Updates revealArchiveInOrganizer using "YES">. Later reads see this changed value.
 116 |    </ArchiveAction>
     | // Closes the ArchiveAction element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
 117 | </Scheme>
     | // Closes the Scheme element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
````
