#!/usr/bin/env python3
"""VoiceOver transcript for one entry of the iOS probe, by VoiceOver's own words.

Launches A11yProbe in its driver mode (see Driver.swift), which opens the entry's screen, moves VoiceOver's
cursor element by element and logs a marker for each; this script streams those markers from the device log
and, after each one, screenshots the phone and OCRs VoiceOver's Caption Panel at the bottom of the screen.
This is the raw output; maintaining/probes/record.py runs it and saves the cleaned recording.

Needs: VoiceOver on with Caption Panel on, the probe app installed, the tunnel running
(pymobiledevice3 remote start-tunnel --native), and tools/ocr built from tools/ocr.swift.
ENTRY is the entry's name, for example aria-live. PROBE in the environment says which app: native (the
default), rn or flutter. The native app has two framework headings; the other two have none.
Usage: voiceover-transcript.py HOST PORT walk ENTRY
       voiceover-transcript.py HOST PORT activate ENTRY swiftui|uikit "label prefix" [presses] [nth]
       PROBE=rn voiceover-transcript.py HOST PORT activate ENTRY "label prefix" [presses] [nth]
"""
import asyncio, os, subprocess, sys, time, warnings, tempfile
warnings.filterwarnings("ignore")
from pymobiledevice3.remote.remote_service_discovery import RemoteServiceDiscoveryService
from pymobiledevice3.services.os_trace import OsTraceService
from pymobiledevice3.services.dvt.instruments.dvt_provider import DvtProvider
from pymobiledevice3.services.dvt.instruments.screenshot import Screenshot

DEVICE = "B672D7B9-BC06-58A4-994D-00837D5FA865"
PROBE = os.environ.get("PROBE", "native")
BUNDLE = {"native": "uk.co.craigabbott.a11yprobe", "rn": "uk.co.craigabbott.a11yprobe.rn", "flutter": "uk.co.craigabbott.a11yprobe.flutter"}[PROBE]
IMAGE = {"native": "A11yProbe", "rn": "A11yProbeRN", "flutter": "Runner"}[PROBE]      # the binary whose log lines carry the markers
HERE = os.path.dirname(os.path.abspath(__file__))
OCR = os.path.join(HERE, "tools", "ocr")
SETTLE = 4.0        # seconds from a marker to the screenshot: after the speech and its hint end, before the driver's next step at 4.5
QUIET = 45          # give up if the app logs no marker for this long
host, port, mode = sys.argv[1], int(sys.argv[2]), sys.argv[3]
rest = sys.argv[4:]
shots = tempfile.mkdtemp(prefix="vo-")

def caption(png):
    r = subprocess.run([OCR, png, "band"], capture_output=True, text=True)
    return " ".join(l.strip() for l in r.stdout.splitlines() if l.strip())

def is_end(text):
    return text.startswith("MARK walk end") or text.startswith("MARK activate end")

async def main():
    rsd = RemoteServiceDiscoveryService((host, port)); await rsd.connect()
    marks = asyncio.Queue()
    live = asyncio.Event()          # set once the log stream has delivered something, so no marker can be missed

    async def read_log():
        # The phone logs thousands of lines a second. This reader does nothing but pick out the driver's markers,
        # so the stream is always drained; reading it between screenshots let it back up and stall (iOS 27).
        async for entry in OsTraceService(rsd).syslog():
            live.set()
            msg = entry.message or ""
            if "MARK" not in msg or IMAGE not in str(entry.image_name or ""):
                continue
            text = msg[msg.index("MARK"):]
            await marks.put((time.monotonic(), text))
            if is_end(text):
                return

    reader = asyncio.create_task(read_log())
    try:
        await asyncio.wait_for(live.wait(), 15)      # the stream must be flowing before the app starts
    except asyncio.TimeoutError:
        pass
    await asyncio.sleep(0.5)
    if PROBE == "native":
        app_args = ["--" + mode] + rest                      # its own driver opens the entry and knows the framework headings
    else:
        entry, more = rest[0], rest[1:]                      # the app opens the entry; the shared driver does the rest
        app_args = ["-entry", entry] + (["-probe", "1"] if PROBE == "rn" else []) + ["--" + mode] + more
    launched = subprocess.run(["xcrun", "devicectl", "device", "process", "launch", "--terminate-existing", "--device", DEVICE, BUNDLE, "--"] + app_args, capture_output=True, text=True)
    if launched.returncode != 0:
        reader.cancel()
        sys.exit(f"could not launch {BUNDLE}. Is it installed? Only two of the three probe apps fit on the iPhone at once: run maintaining/probes/install.py ios {PROBE}\n" + launched.stderr[-300:])
    out = []                        # (marker, OCR task or None), in order
    async with DvtProvider(rsd) as dvt, Screenshot(dvt) as shot:
        n = 0
        while True:
            try:
                at, text = await asyncio.wait_for(marks.get(), QUIET)
            except asyncio.TimeoutError:
                out.append((f"MARK gave up: no marker from the app for {QUIET} seconds", None)); break
            if text.startswith("MARK focus") or text.startswith("MARK press") or text.startswith("MARK refocus"):
                await asyncio.sleep(max(0.0, at + SETTLE - time.monotonic()))
                png = os.path.join(shots, f"{n:03d}.png"); n += 1
                with open(png, "wb") as f: f.write(await shot.get_screenshot())
                out.append((text, asyncio.create_task(asyncio.to_thread(caption, png))))   # OCR alongside, so the next screenshot is on time
            else:
                out.append((text, None))
            if is_end(text): break
    reader.cancel()
    for text, task in out:
        print(text if task is None else f"{text}\n    VoiceOver: {await task}", flush=True)

asyncio.run(main())
