pluginManagement { repositories { google(); mavenCentral(); gradlePluginPortal() } }
dependencyResolutionManagement { repositories { google(); mavenCentral() } }
rootProject.name = "A11yProbeAndroid"
// :app is the Jetpack Compose probe, and its androidTest holds the TalkBack walker. :views is the Android Views probe.
include(":app", ":views")
