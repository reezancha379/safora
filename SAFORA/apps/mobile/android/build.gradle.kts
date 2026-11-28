
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Keep Android build outputs in the shared build directory.
val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()

rootProject.layout.buildDirectory.value(newBuildDir)

// Use a separate build directory for each subproject.
subprojects {
    val newSubprojectBuildDir: Directory =
        newBuildDir.dir(project.name)

    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

// Ensure the app project is evaluated before dependent subprojects.
subprojects {
    project.evaluationDependsOn(":app")
}

// Clean generated build files.
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
