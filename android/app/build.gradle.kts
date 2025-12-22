import java.util.Base64

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

dependencies {
    implementation(platform("com.google.firebase:firebase-bom:34.7.0"))
    implementation("com.google.firebase:firebase-analytics")
}

android {
    namespace = "com.cancionero.app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlin {
        jvmToolchain(17)
    }

    // Leer dart-defines (variables pasadas desde launch.json)
    val dartDefines = mutableMapOf<String, String>()
    if (project.hasProperty("dart-defines")) {
        val defines = project.property("dart-defines") as String
        defines.split(",").forEach { define ->
            val decoded = String(Base64.getDecoder().decode(define))  // ← Sin java.util
            val pair = decoded.split("=")
            if (pair.size == 2) {
                dartDefines[pair[0]] = pair[1]
            }
        }
    }

    // Determinar qué archivo .env usar
    val envFileName = dartDefines["ENV_FILE"] ?: "dev.env"
    val envFile = file("../../lib/config/env/$envFileName")
    
    // Leer variables del archivo .env
    val envVariables = mutableMapOf<String, String>()
    if (envFile.exists()) {
        envFile.readLines().forEach { line ->
            if (line.contains("=") && !line.startsWith("#")) {
                val parts = line.split("=", limit = 2)
                if (parts.size == 2) {
                    envVariables[parts[0].trim()] = parts[1].trim()
                }
            }
        }
    }

    defaultConfig {
        applicationId = "com.cancionero.app"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    flavorDimensions += "environment"

    productFlavors {
        create("dev") {
            dimension = "environment"
            applicationIdSuffix = ".dev"
            versionNameSuffix = "-dev"
        }
        create("prod") {
            dimension = "environment"
        }
    }

    // Asignar nombre de la app según el flavor
    productFlavors.forEach { flavor ->
        val appName = when (flavor.name) {
            "dev" -> envVariables["CI_APP_NAME"] ?: "Cancionero Dev"
            "prod" -> envVariables["CI_APP_NAME"] ?: "Cancionero"
            else -> "Cancionero"
        }
        flavor.resValue("string", "app_name", appName)
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}