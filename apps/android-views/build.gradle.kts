plugins {
    id("com.android.application") version "8.7.3"
    id("org.jetbrains.kotlin.android") version "2.0.21"
}
android {
    namespace = "uk.co.craigabbott.a11yprobe.views"
    compileSdk = 36     // Android 16, for addLabeledBy (aria-labelledby) and setExpandedState (aria-expanded); the app still targets 35
    defaultConfig { applicationId = "uk.co.craigabbott.a11yprobe.views"; minSdk = 26; targetSdk = 35; versionCode = 1; versionName = "1" }
    compileOptions { sourceCompatibility = JavaVersion.VERSION_17; targetCompatibility = JavaVersion.VERSION_17 }
    kotlinOptions { jvmTarget = "17" }
}
dependencies {
    implementation("androidx.core:core-ktx:1.15.0")
    implementation("com.google.android.material:material:1.12.0")     // for MaterialCheckBox, on the aria-checked screen
}
