#!/usr/bin/env python3
"""VoiceOver transcript for the iOS probe, by VoiceOver's own words.

Launches A11yProbe in its driver mode (see Driver.swift), which moves VoiceOver's cursor element by
element and logs a marker for each; this script streams those markers from the device log and, after
each one, screenshots the phone and OCRs VoiceOver's Caption Panel at the bottom of the screen.

Needs: VoiceOver on with Caption Panel on, the probe app installed, the tunnel running
(pymobiledevice3 remote start-tunnel --native), and tools/ocr built from tools/ocr.swift.
Usage: voiceover-transcript.py HOST PORT walk [from] [to]
       voiceover-transcript.py HOST PORT activate "label prefix" [presses]
"""
import asyncio, os, subprocess, sys, warnings, tempfile
warnings.filterwarnings("ignore")
from pymobiledevice3.remote.remote_service_discovery import RemoteServiceDiscoveryService
from pymobiledevice3.services.os_trace import OsTraceService
from pymobiledevice3.services.dvt.instruments.dvt_provider import DvtProvider
from pymobiledevice3.services.dvt.instruments.screenshot import Screenshot

DEVICE = "B672D7B9-BC06-58A4-994D-00837D5FA865"
BUNDLE = "uk.co.craigabbott.a11yprobe"
HERE = os.path.dirname(os.path.abspath(__file__))
OCR = os.path.join(HERE, "tools", "ocr")
host, port, mode = sys.argv[1], int(sys.argv[2]), sys.argv[3]
rest = sys.argv[4:]
shots = tempfile.mkdtemp(prefix="vo-")

def caption(png):
    r = subprocess.run([OCR, png, "band"], capture_output=True, text=True)
    return " ".join(l.strip() for l in r.stdout.splitlines() if l.strip())

async def main():
    rsd = RemoteServiceDiscoveryService((host, port)); await rsd.connect()
    async with DvtProvider(rsd) as dvt, Screenshot(dvt) as shot:
        trace = OsTraceService(rsd)
        args = ["xcrun", "devicectl", "device", "process", "launch", "--terminate-existing", "--device", DEVICE, BUNDLE, "--" + mode] + rest
        subprocess.run(args, capture_output=True)
        n = 0
        async for entry in trace.syslog():
            msg = entry.message or ""
            if "MARK" not in msg: continue
            text = msg[msg.index("MARK"):]
            if text.startswith("MARK focus") or text.startswith("MARK press") or text.startswith("MARK refocus"):
                await asyncio.sleep(1.9)
                png = os.path.join(shots, f"{n:03d}.png"); n += 1
                with open(png, "wb") as f: f.write(await shot.get_screenshot())
                print(f"{text}\n    VoiceOver: {caption(png)}", flush=True)
            else:
                print(text, flush=True)
            if text.startswith("MARK walk end") or text.startswith("MARK activate end"): break

asyncio.run(main())
