#!/usr/bin/env python3
"""Moves focus through the foreground app with Apple's accessibility audit service while VoiceOver is
running with its Caption Panel on, screenshots the phone after each move, and OCRs the caption panel.
If VoiceOver's cursor follows the audit focus, the result is VoiceOver's exact spoken text per element.

Needs: VoiceOver on, Settings > Accessibility > VoiceOver > Caption Panel on, the tunnel running
(pymobiledevice3 remote start-tunnel --native), and tools/ocr built from tools/ocr.swift.
Usage: voiceover-caption-walk.py HOST PORT [max_moves] [out_dir]
"""
import asyncio, os, subprocess, sys, warnings, time
warnings.filterwarnings("ignore")
from pymobiledevice3.remote.remote_service_discovery import RemoteServiceDiscoveryService
from pymobiledevice3.services.accessibilityaudit import AccessibilityAudit, Direction
from pymobiledevice3.services.dvt.instruments.dvt_provider import DvtProvider
from pymobiledevice3.services.dvt.instruments.screenshot import Screenshot

host, port = sys.argv[1], int(sys.argv[2])
max_moves = int(sys.argv[3]) if len(sys.argv) > 3 else 400
out = sys.argv[4] if len(sys.argv) > 4 else "/tmp/vo-captions"
os.makedirs(out, exist_ok=True)
OCR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "tools", "ocr")

def caption(png):
    # The caption panel sits at the bottom of the screen; keep text in the bottom 22%.
    r = subprocess.run([OCR, png, "0.78"], capture_output=True, text=True)
    lines = [l for l in r.stdout.splitlines() if l.strip()]
    return " ".join(lines)

async def main():
    rsd = RemoteServiceDiscoveryService((host, port)); await rsd.connect()
    async with DvtProvider(rsd) as dvt, Screenshot(dvt) as shot:
        async with AccessibilityAudit(rsd) as ax:
            await ax.set_app_monitoring_enabled(True)
            last = None; repeats = 0
            for i in range(max_moves):
                await ax.move_focus(Direction.Next)
                await asyncio.sleep(2.2)
                png = os.path.join(out, f"{i:03d}.png")
                with open(png, "wb") as f: f.write(await shot.get_screenshot())
                text = caption(png)
                print(f"{i:03d}: {text}", flush=True)
                if text == last: repeats += 1
                else: repeats = 0
                last = text
                if repeats >= 3: print("no change for 3 moves, stopping"); break

asyncio.run(main())
