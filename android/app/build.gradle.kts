plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
}

val ciKeystorePath = System.getenv("ANDROID_KEYSTORE_PATH")

android {
    namespace = "com.example.forgot_pay"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.example.forgot_pay"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            if (!ciKeystorePath.isNullOrBlank()) {
                storeFile = file(ciKeystorePath)

                storePassword = requireNotNull(
                    System.getenv("ANDROID_STORE_PASSWORD")
                ) {
                    "Не задан ANDROID_STORE_PASSWORD"
                }

                keyAlias = requireNotNull(
                    System.getenv("ANDROID_KEY_ALIAS")
                ) {
                    "Не задан ANDROID_KEY_ALIAS"
                }

                keyPassword = requireNotNull(
                    System.getenv("ANDROID_KEY_PASSWORD")
                ) {
                    "Не задан ANDROID_KEY_PASSWORD"
                }
            }
        }
    }

    buildTypes {
        release {
            signingConfig =
                if (!ciKeystorePath.isNullOrBlank()) {
                    signingConfigs.getByName("release")
                } else {
                    signingConfigs.getByName("debug")
                }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}