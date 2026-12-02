plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.piment_diagnostic"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.example.piment_diagnostic"
        minSdk = 24
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    packaging {
        resources {
            pickFirsts += setOf(
                "**/libc++_shared.so",
                "**/libtensorflowlite_jni.so"
            )
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17)
    }
}

flutter {
    source = "../.."
}
configurations.all {
    resolutionStrategy.dependencySubstitution {
        substitute(module("org.tensorflow:tensorflow-lite"))
            .using(module("com.google.ai.edge.litert:litert:1.4.0"))
        substitute(module("org.tensorflow:tensorflow-lite-api"))
            .using(module("com.google.ai.edge.litert:litert-api:1.4.0"))
        substitute(module("org.tensorflow:tensorflow-lite-gpu"))
            .using(module("com.google.ai.edge.litert:litert-gpu:1.4.0"))
        substitute(module("org.tensorflow:tensorflow-lite-gpu-api"))
            .using(module("com.google.ai.edge.litert:litert-gpu-api:1.4.0"))
    }
}