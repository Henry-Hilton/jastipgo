# android/build.gradle.kts

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/android/build.gradle.kts)

24 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | allprojects {
     | // Provides allprojects { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   2 |     repositories {
     | // Continues the surrounding declaration or expression near allprojects {. This value or token is interpreted with the adjacent lines.
   3 |         google()
     | // Calls or declares google with the shown arguments. Different inputs can change its result, selection or side effects.
   4 |         mavenCentral()
     | // Calls or declares mavenCentral with the shown arguments. Different inputs can change its result, selection or side effects.
   5 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
   6 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
   7 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   8 | val newBuildDir: Directory =
     | // Provides val newBuildDir: Directory = to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   9 |     rootProject.layout.buildDirectory
     | // Continues the surrounding declaration or expression near val newBuildDir: Directory =. This value or token is interpreted with the adjacent lines.
  10 |         .dir("../../build")
     | // Calls or declares .dir with the shown arguments. Different inputs can change its result, selection or side effects.
  11 |         .get()
     | // Calls or declares .get with the shown arguments. Different inputs can change its result, selection or side effects.
  12 | rootProject.layout.buildDirectory.value(newBuildDir)
     | // Calls or declares rootProject.layout.buildDirectory.value with the shown arguments. Different inputs can change its result, selection or side effects.
  13 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  14 | subprojects {
     | // Provides subprojects { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  15 |     val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
     | // Continues the surrounding declaration or expression near subprojects {. This value or token is interpreted with the adjacent lines.
  16 |     project.layout.buildDirectory.value(newSubprojectBuildDir)
     | // Calls or declares project.layout.buildDirectory.value with the shown arguments. Different inputs can change its result, selection or side effects.
  17 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  18 | subprojects {
     | // Continues the surrounding declaration or expression near }. This value or token is interpreted with the adjacent lines.
  19 |     project.evaluationDependsOn(":app")
     | // Calls or declares project.evaluationDependsOn with the shown arguments. Different inputs can change its result, selection or side effects.
  20 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  21 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  22 | tasks.register<Delete>("clean") {
     | // Provides tasks.register<Delete>("clean") { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  23 |     delete(rootProject.layout.buildDirectory)
     | // Calls or declares delete with the shown arguments. Different inputs can change its result, selection or side effects.
  24 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
