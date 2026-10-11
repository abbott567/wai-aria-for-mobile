#!/bin/sh
# Runs the TalkBack walker on the connected phone and prints what TalkBack spoke, with the markers.
# Usage: ./talkback-run.sh walk [from] [to]      ./talkback-run.sh click "target text" [clicks]
set -e
ADB=${ADB:-$HOME/Library/Android/sdk/platform-tools/adb}
APP=uk.co.craigabbott.a11yprobe.compose
mode=$1; shift
case "$mode" in
  walk)  extra="-e mode walk -e from ${1:-1} -e to ${2:-44}";;
  click) extra="-e mode click -e target '$1' -e clicks ${2:-1}";;
  *) echo "usage: $0 walk [from] [to] | click \"target\" [clicks]"; exit 1;;
esac
$ADB shell svc power stayon usb >/dev/null 2>&1 || true
TB=com.google.android.marvin.talkback
if [ "$($ADB shell settings get secure enabled_accessibility_services | tr -d '\r')" != "$TB/$TB.TalkBackService" ]; then $ADB shell settings put secure enabled_accessibility_services $TB/$TB.TalkBackService; $ADB shell settings put secure accessibility_enabled 1; sleep 5; fi
$ADB shell input keyevent KEYCODE_WAKEUP; $ADB shell wm dismiss-keyguard >/dev/null 2>&1 || true
$ADB shell am force-stop $APP
$ADB shell am start -n $APP/.MainActivity >/dev/null
sleep 3
$ADB logcat -G 64M >/dev/null 2>&1 || true
$ADB logcat -c
raw=$(mktemp)
$ADB logcat -v threadtime > "$raw" 2>/dev/null &
logpid=$!
$ADB shell "am instrument -w $extra $APP.test/androidx.test.runner.AndroidJUnitRunner" >/dev/null 2>&1 || true
sleep 2; kill $logpid 2>/dev/null || true; wait $logpid 2>/dev/null || true
cat "$raw" | grep -E "I probe +: MARK|TalkBackFeedbackProvider: +(TYPE_[A-Z_]+|EVENT_SPEAK_HINT):  ttsOutput= [^ ]" \
  | sed -E 's/^[0-9-]+ [0-9:.]+ +[0-9]+ +[0-9]+ [VI] (probe +: |talkback: +TalkBackFeedbackProvider: +)//; s/ +(queueMode=[0-9]+|ttsAddToHistory|forceFeedback[A-Za-z]+|refreshSourceNode|ttsSkipDuplicate|ttsClearQueueGroup|ttsInterruptSameGroup|advanceContinuousReading|preventDeviceSleep|haptic=[0-9]+|earcon=[0-9]+|flushGlobalTtsQueue|ttsForceFeedback[A-Za-z]*)//g; s/ +$//'
