#!/bin/sh
# Records what macOS VoiceOver speaks for one entry of the web reference page in Safari, via VoiceOver's AppleScript
# interface (VoiceOver Utility > General > "Allow VoiceOver to be controlled with AppleScript" must be on).
# Output is muted for the run and restored afterwards; VoiceOver is quit at the end.
# This is the raw output; maintaining/probes/record.py runs it and saves the cleaned recording.
# It takes over Safari and VoiceOver for about a minute, so do not run it while using the Mac.
# ENTRY is the entry's name, for example aria-live.
# Usage: ./voiceover-mac-transcript.sh walk ENTRY [max_moves]
#        ./voiceover-mac-transcript.sh activate ENTRY "phrase prefix" [presses]
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
[ $# -ge 2 ] || { echo "usage: $0 walk ENTRY [max] | activate ENTRY \"prefix\" [presses]"; exit 1; }
mode=$1; entry=$2; shift 2
PAGE="file://$HERE/index.html#$entry"
vol=$(osascript -e 'output volume of (get volume settings)')
muted=$(osascript -e 'output muted of (get volume settings)')
osascript -e 'set volume with output muted'
restore() { osascript -e "set volume output volume $vol"; [ "$muted" = "true" ] || osascript -e 'set volume without output muted'; osascript -e 'tell application "VoiceOver" to quit' 2>/dev/null || true; }
trap restore EXIT
# Open the page and wait until Safari is really showing it. A Safari that has only just started
# can replace the page with its start page, so the URL is set again until it sticks.
load_page() {
  osascript <<APPLESCRIPT
tell application "Safari"
  activate
  delay 1
  if (count of windows) = 0 then make new document
  set URL of front document to "$1"
  set ok to "no"
  repeat 24 times
    delay 0.5
    try
      if (URL of front document) contains "index.html" then
        set ok to "yes"
        exit repeat
      end if
    end try
    set URL of front document to "$1"
  end repeat
  return ok
end tell
APPLESCRIPT
}
[ "$(load_page "$PAGE")" = "yes" ] || { echo "Safari did not open $PAGE" >&2; exit 1; }
osascript <<APPLESCRIPT
delay 1
tell application "VoiceOver" to launch
delay 4
tell application "Safari" to activate
delay 1
APPLESCRIPT
phrase() { osascript -e 'tell application "VoiceOver" to get content of last phrase' 2>/dev/null; }
move() { osascript -e 'tell application "VoiceOver" to tell vo cursor to move right' 2>/dev/null; sleep 0.9; }
back() { osascript -e 'tell application "VoiceOver" to tell vo cursor to move left' 2>/dev/null; sleep 0.9; }
# Get the VO cursor into the page. It may start in Safari's toolbar, so step right until it is on the web content
# area, which is spoken as the page title followed by "web content", then step into it. Succeeds once it is inside.
enter() {
  i=0; while [ $i -lt 40 ]; do i=$((i+1)); p=$(phrase)
    case "$p" in *"web content"*) break;; *"All entries"*|*"heading level"*|*"End of reference page"*) return 0;; esac
    move
  done
  area=$(phrase)
  i=0; while [ $i -lt 4 ]; do i=$((i+1)); osascript -e 'tell application "VoiceOver" to tell vo cursor to move into' 2>/dev/null || true; sleep 1; [ "$(phrase)" != "$area" ] && return 0; done
  return 1
}
# A Safari that has only just started does not build the page for a screen reader until one is running, so the
# first attempt cannot step in. Loading the page again, now that VoiceOver is up, puts that right.
if ! enter; then
  osascript -e 'tell application "Safari" to set URL of front document to "about:blank"' 2>/dev/null; sleep 1
  [ "$(load_page "$PAGE")" = "yes" ] || { echo "Safari did not reopen $PAGE" >&2; exit 1; }
  sleep 3
  enter || { echo "VoiceOver could not step into the page" >&2; exit 1; }
fi
# Rewind to the first item on the page, so a walk starts from the top wherever the cursor landed.
i=0; last=""; while [ $i -lt 30 ]; do i=$((i+1)); back; p=$(phrase); [ "$p" = "$last" ] && break; last=$p; done
echo "$(phrase)"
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
  *) echo "usage: $0 walk ENTRY [max] | activate ENTRY \"prefix\" [presses]"; exit 1;;
esac
