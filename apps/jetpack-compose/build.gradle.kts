plugins {
    id("com.android.application") version "8.7.3"
    id("org.jetbrains.kotlin.android") version "2.0.21"
    id("org.jetbrains.kotlin.plugin.compose") version "2.0.21"
}
android {
    namespace = "uk.co.craigabbott.a11yprobe.compose"
    compileSdk = 35
    defaultConfig { applicationId = "uk.co.craigabbott.a11yprobe.compose"; minSdk = 26; targetSdk = 35; versionCode = 1; versionName = "1" }
    buildFeatures { compose = true }
    compileOptions { sourceCompatibility = JavaVersion.VERSION_17; targetCompatibility = JavaVersion.VERSION_17 }
    kotlinOptions { jvmTarget = "17" }
}
dependencies {
    val bom = platform("androidx.compose:compose-bom:2025.06.01")
    implementation(bom)
    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.material3:material3")
    implementation("androidx.compose.material:material-icons-core")
    implementation("androidx.activity:activity-compose:1.9.3")
    // No source file uses these two, but they set which versions of the androidx libraries the app is built with:
    // without them androidx.core drops from 1.15.0 to 1.13.1. Compose's accessibility support is built on that
    // library, so taking them out means testing every screen again.
    implementation("androidx.core:core-ktx:1.15.0")
    implementation("com.google.android.material:material:1.12.0")
}
