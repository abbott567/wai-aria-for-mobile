#!/usr/bin/env python3
"""Walks the probe app's accessibility elements on a connected iPhone through Apple's accessibility
audit service (the one Xcode's Accessibility Inspector uses) and prints each element's spoken
description. No VoiceOver audio is involved: the description is the string the accessibility
runtime composes for the element, so wording can differ slightly from what VoiceOver says.

Needs pymobiledevice3 and, on iOS 17+, a tunnel:  pymobiledevice3 remote start-tunnel --native
Usage: voiceover-walk.py HOST PORT walk [from_section] [to_section]
       voiceover-walk.py HOST PORT press "target prefix" [presses]
"""
import asyncio, re, sys, warnings
warnings.filterwarnings("ignore")
from pymobiledevice3.remote.remote_service_discovery import RemoteServiceDiscoveryService
from pymobiledevice3.services.accessibilityaudit import AccessibilityAudit, Direction

host, port, mode = sys.argv[1], int(sys.argv[2]), sys.argv[3]
SECTION = re.compile(r"^(\d+)\. ")

def section_of(text):
    m = SECTION.match(text or "")
    return int(m.group(1)) if m else None

async def walk(ax, lo, hi):
    section = 0
    async for el in ax.iter_elements():
        d = el.spoken_description or el.caption or ""
        s = section_of(d)
        if s is not None:
            section = s
            if section > hi: break
            print(f"\n## {section}")
        if section < lo: continue
        extra = f"   [caption: {el.caption}]" if el.caption and el.caption != d else ""
        print(f"  {d}{extra}", flush=True)

async def press(ax, target, presses):
    target = target.lower()
    async for el in ax.iter_elements():
        d = el.spoken_description or el.caption or ""
        if d.lower().startswith(target):
            print(f"focused: {d}")
            ident = el.element.identifier
            for i in range(presses):
                await ax.perform_press(ident)
                await asyncio.sleep(2.0)
                # drain any focus-change events that the press produced
                while True:
                    try:
                        name, args = await asyncio.wait_for(ax._event_queue.get(), timeout=0.5)
                    except asyncio.TimeoutError:
                        break
                    payload = ax._extract_event_payload(args)
                    if payload is None: continue
                    from pymobiledevice3.services.accessibilityaudit import deserialize_object
                    data = deserialize_object(payload)
                    item = data[0] if isinstance(data, list) and data else data
                    desc = getattr(item, "spoken_description", None)
                    print(f"after press {i+1}: event {name} -> {desc}")
            # move away and back to re-read the element
            await ax.move_focus(Direction.Previous); await asyncio.sleep(1.0)
            await ax.move_focus(Direction.Next); await asyncio.sleep(1.0)
            while True:
                try:
                    name, args = await asyncio.wait_for(ax._event_queue.get(), timeout=0.5)
                except asyncio.TimeoutError:
                    break
                payload = ax._extract_event_payload(args)
                if payload is None: continue
                from pymobiledevice3.services.accessibilityaudit import deserialize_object
                data = deserialize_object(payload)
                item = data[0] if isinstance(data, list) and data else data
                print(f"refocus: {getattr(item, 'spoken_description', None)}")
            return
    print("target not found")

async def main():
    rsd = RemoteServiceDiscoveryService((host, port))
    await rsd.connect()
    async with AccessibilityAudit(rsd) as ax:
        if mode == "walk":
            lo = int(sys.argv[4]) if len(sys.argv) > 4 else 1
            hi = int(sys.argv[5]) if len(sys.argv) > 5 else 44
            await walk(ax, lo, hi)
        else:
            await press(ax, sys.argv[4], int(sys.argv[5]) if len(sys.argv) > 5 else 1)

asyncio.run(main())
