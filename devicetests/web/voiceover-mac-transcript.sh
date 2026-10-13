#!/bin/sh
# Records what macOS VoiceOver speaks for the web reference page in Safari, via VoiceOver's AppleScript
# interface (VoiceOver Utility > General > "Allow VoiceOver to be controlled with AppleScript" must be on).
# Output is muted for the run and restored afterwards; VoiceOver is quit at the end.
# Usage: ./voiceover-mac-transcript.sh walk [max_moves]
#        ./voiceover-mac-transcript.sh activate "phrase prefix" [presses]
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
PAGE="file://$HERE/index.html"
mode=$1; shift
vol=$(osascript -e 'output volume of (get volume settings)')
muted=$(osascript -e 'output muted of (get volume settings)')
osascript -e 'set volume with output muted'
restore() { osascript -e "set volume output volume $vol"; [ "$muted" = "true" ] || osascript -e 'set volume without output muted'; osascript -e 'tell application "VoiceOver" to quit' 2>/dev/null || true; }
trap restore EXIT
osascript <<APPLESCRIPT
tell application "Safari"
  activate
  if (count of windows) = 0 then make new document
  set URL of front document to "$PAGE"
end tell
delay 2
tell application "VoiceOver" to launch
delay 4
tell application "Safari" to activate
delay 1
APPLESCRIPT
phrase() { osascript -e 'tell application "VoiceOver" to get content of last phrase' 2>/dev/null; }
move() { osascript -e 'tell application "VoiceOver" to tell vo cursor to move right' 2>/dev/null; sleep 0.9; }
# Get the VO cursor onto the page: step right until the page's own heading is reached (the cursor may start in Safari's toolbar).
osascript -e 'tell application "VoiceOver" to tell vo cursor to move into' 2>/dev/null || true; sleep 1
i=0; while [ $i -lt 60 ]; do i=$((i+1)); p=$(phrase); case "$p" in *"ARIA reference examples"*) break;; esac; move; done
case "$mode" in
  walk)
    max=${1:-600}; last=""; same=0; i=0
    while [ $i -lt $max ]; do
      i=$((i+1)); move; p=$(phrase)
      echo "$p"
      case "$p" in *"End of reference page"*) break;; esac
      if [ "$p" = "$last" ]; then same=$((same+1)); [ $same -ge 4 ] && break; else same=0; fi
      last=$p
    done;;
  activate)
    target=$(printf '%s' "$1" | tr 'A-Z' 'a-z'); presses=${2:-1}; i=0
    while [ $i -lt 600 ]; do
      i=$((i+1)); move; p=$(phrase)
      case "$(printf '%s' "$p" | tr 'A-Z' 'a-z')" in
        "$target"*)
          echo "focused: $p"; n=0
          while [ $n -lt $presses ]; do n=$((n+1)); osascript -e 'tell application "VoiceOver" to tell vo cursor to perform action' 2>/dev/null; sleep 3; echo "after press $n: $(phrase)"; done
          osascript -e 'tell application "VoiceOver" to tell vo cursor to move left' 2>/dev/null; sleep 0.9
          osascript -e 'tell application "VoiceOver" to tell vo cursor to move right' 2>/dev/null; sleep 0.9
          echo "refocus: $(phrase)"; exit 0;;
        *"End of reference page"*) echo "target not found"; exit 1;;
      esac
    done;;
  *) echo "usage: $0 walk [max] | activate \"prefix\" [presses]"; exit 1;;
esac
