#!/bin/sh
# Runs the TalkBack walker on the connected phone for one entry and prints what TalkBack spoke, with the markers.
# This is the raw output; maintaining/probes/record.py runs it and saves the cleaned recording.
# ENTRY is the entry's name, for example aria-live.
# PROBE says which app: compose (the default), views, rn or flutter. The walker itself is in the Compose probe's
# test APK, so that app must be installed whichever one is being recorded.
# Usage: ./talkback-run.sh walk ENTRY
#        PROBE=views ./talkback-run.sh click ENTRY "target text" [clicks] [nth]
set -e
ADB=${ADB:-$HOME/Library/Android/sdk/platform-tools/adb}
APP=uk.co.craigabbott.a11yprobe.compose
PROBE=${PROBE:-compose}
case "$PROBE" in
  compose) TARGET=$APP;;
  views)   TARGET=uk.co.craigabbott.a11yprobe.views;;
  rn)      TARGET=uk.co.craigabbott.a11yprobe.rn;;
  flutter) TARGET=uk.co.craigabbott.a11yprobe.flutter;;
  *) echo "PROBE must be compose, views, rn or flutter"; exit 1;;
esac
usage() { echo "usage: [PROBE=compose|views|rn|flutter] $0 walk ENTRY | click ENTRY \"target\" [clicks] [nth]"; exit 1; }
[ $# -ge 2 ] || usage
mode=$1; entry=$2; shift 2
case "$mode" in
  walk)  extra="-e app $TARGET -e mode walk -e entry $entry";;
  click) [ $# -ge 1 ] || usage; extra="-e app $TARGET -e mode click -e entry $entry -e target '$1' -e clicks ${2:-1} -e nth ${3:-1}";;
  *) usage;;
esac
$ADB shell svc power stayon usb >/dev/null 2>&1 || true
TB=com.google.android.marvin.talkback
if [ "$($ADB shell settings get secure enabled_accessibility_services | tr -d '\r')" != "$TB/$TB.TalkBackService" ]; then $ADB shell settings put secure enabled_accessibility_services $TB/$TB.TalkBackService; $ADB shell settings put secure accessibility_enabled 1; sleep 5; fi
$ADB shell input keyevent KEYCODE_WAKEUP; $ADB shell wm dismiss-keyguard >/dev/null 2>&1 || true
$ADB shell am force-stop $APP
[ "$TARGET" = "$APP" ] || $ADB shell am force-stop $TARGET
case "$PROBE" in
  compose) $ADB shell am start -n $APP/.MainActivity --es entry "$entry" >/dev/null;;
  views)   $ADB shell am start -n $TARGET/.MainActivity --es entry "$entry" >/dev/null;;
  rn)      $ADB shell am start -a android.intent.action.VIEW -n $TARGET/com.a11yprobern.MainActivity -d "a11yprobe://$entry" >/dev/null;;
  flutter) $ADB shell am start -n $TARGET/uk.co.craigabbott.a11yprobe.a11yprobe_flutter.MainActivity --es entry "$entry" >/dev/null;;
esac
sleep 5
$ADB logcat -G 64M >/dev/null 2>&1 || true
$ADB logcat -c
raw=$(mktemp)
$ADB logcat -v threadtime > "$raw" 2>/dev/null &
logpid=$!
$ADB shell "am instrument -w $extra $APP.test/androidx.test.runner.AndroidJUnitRunner" >/dev/null 2>&1 || true
sleep 2; kill $logpid 2>/dev/null || true; wait $logpid 2>/dev/null || true
# Strip the log's own decoration first, then keep the markers and whatever was spoken. The spoken text can start with
# a space, when the app's own text does, so it is the emptiness of what is left that decides, not its first character.
# The log starts a new line wherever the spoken text has a line break, as a Flutter table row's does. Put those back
# on one line first: a line of speech is whole once it reaches TalkBack's own "queueMode=" note.
awk '
  function flush() { if (held != "") print held; held = "" }
  {
    if (held != "") {
      more = $0
      if ($0 !~ /ttsOutput=/ && sub(/^[0-9-]+ [0-9:.]+ +[0-9]+ +[0-9]+ [A-Z] talkback: +TalkBackFeedbackProvider: +/, "", more)) {
        held = held " " more
        if (more ~ /queueMode=/) flush()
        next
      }
      flush()
    }
    if ($0 ~ /TalkBackFeedbackProvider: .*ttsOutput=/ && $0 !~ /queueMode=/) { held = $0; next }
    print
  }
  END { flush() }' "$raw" | grep -E "I probe +: MARK|TalkBackFeedbackProvider: +(TYPE_[A-Z_]+|EVENT_SPEAK_HINT):  ttsOutput=" \
  | sed -E 's/^[0-9-]+ [0-9:.]+ +[0-9]+ +[0-9]+ [VI] (probe +: |talkback: +TalkBackFeedbackProvider: +)//; s/ +(queueMode=("[^"]*"|[0-9]+)|ttsAddToHistory|forceFeedback[A-Za-z]+|refreshSourceNode|ttsSkipDuplicate|ttsClearQueueGroup(=[0-9]+)?|ttsInterruptSameGroup(=[0-9]+)?|advanceContinuousReading|preventDeviceSleep|haptic=[0-9]+|earcon=[0-9]+|flushGlobalTtsQueue|ttsForceFeedback[A-Za-z]*)//g; s/ +$//' \
  | grep -E "^MARK|ttsOutput= *[^ ]"
