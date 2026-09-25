#!/bin/sh
# Builds the probe APK with the SDK build tools alone, no Gradle. Run from this directory.
set -e
ANDROID_HOME=${ANDROID_HOME:-$HOME/Library/Android/sdk}
JAVA_HOME=${JAVA_HOME:-/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home}
BT=$ANDROID_HOME/build-tools/35.0.0
JAR=$ANDROID_HOME/platforms/android-35/android.jar
rm -rf out && mkdir -p out/compiled out/classes out/gen
"$BT/aapt2" compile --dir res -o out/compiled/res.zip
"$BT/aapt2" link -o out/unaligned.apk -I "$JAR" --manifest AndroidManifest.xml --java out/gen out/compiled/res.zip
"$JAVA_HOME/bin/javac" -source 17 -target 17 -cp "$JAR" -d out/classes $(find src out/gen -name '*.java')
"$BT/d8" --release --lib "$JAR" --output out $(find out/classes -name '*.class')
cd out && zip -q unaligned.apk classes.dex && cd ..
"$BT/zipalign" -f 4 out/unaligned.apk out/aligned.apk
KS=$HOME/.android/debug.keystore
[ -f "$KS" ] || "$JAVA_HOME/bin/keytool" -genkeypair -v -keystore "$KS" -storepass android -alias androiddebugkey -keypass android -dname "CN=Android Debug,O=Android,C=US" -keyalg RSA -keysize 2048 -validity 10000 >/dev/null 2>&1
"$BT/apksigner" sign --ks "$KS" --ks-pass pass:android --out out/probe.apk out/aligned.apk
echo "built out/probe.apk"
