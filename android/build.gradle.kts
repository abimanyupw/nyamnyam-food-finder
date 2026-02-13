buildscript {
    // Definisi versi yang kompatibel untuk tahun 2026
    val kotlinVersion = "1.9.22"
    val agpVersion = "8.1.0" // Upgrade dari 7.3.0 untuk memperbaiki isu shim

    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        // PERBAIKAN: Gunakan AGP versi 8.x untuk kompatibilitas Kotlin 1.9
        classpath("com.android.tools.build:gradle:$agpVersion")
        classpath("org.jetbrains.kotlin:kotlin-gradle-plugin:$kotlinVersion")
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Konfigurasi Build Directory standar Flutter
val newBuildDir: Directory = rootProject.layout.buildDirectory
    .dir("../../build")
    .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}