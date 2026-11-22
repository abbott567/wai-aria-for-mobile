"""The captions the six test apps draw above their examples, such as "Use Toggle", and the web page's own sentences.

A caption is the app's own label for an example. It is text on the screen, so a screen reader reads it as it
passes, but it is no part of the component under test, and a recording is of what the components themselves
announce. record.py saves a caption as a comment, "# Use Toggle", that names the example below it, and build.py
refuses a walk that has one as if it had been announced. The web reference has no captions, but half its sections
open with a sentence saying what the example is, such as "A button whose only content is an icon, named by
aria-label.", and that is treated the same way. Both scripts read them from here, and this reads them from the
apps' own source, so there is no second list to keep.
"""
import html
import re
from pathlib import Path

APPS = Path(__file__).parent
# framework -> the folder under src/apps/ and the files in it where its captions are written
CAPTION_SOURCES = {"swiftui": ("ios/SwiftUI", "*.swift"), "uikit": ("ios/UIKit", "*.swift"),
                   "compose": ("android/app/src/main", "*.kt"), "views": ("android/views/src/main", "*.kt"),
                   "react-native": ("react-native", "entries.tsx"), "flutter": ("flutter/lib", "entries.dart")}
_captions = {}


def captions(framework):
    """The captions one app draws above its examples, or for "web" the sentence that opens a section of the page."""
    if framework == "web":
        if "web" not in _captions:
            page = (APPS / "web" / "index.html").read_text()
            plain = lambda h: re.sub(r"\s+", " ", html.unescape(re.sub(r"<[^>]+>", "", h))).strip()
            _captions["web"] = {plain(p) for p in re.findall(r'<p class="what">(.*?)</p>', page, re.S)}
        return _captions["web"]
    if framework not in CAPTION_SOURCES:
        return set()
    if framework not in _captions:
        folder, pattern = CAPTION_SOURCES[framework]
        src = "".join(f.read_text() for f in sorted((APPS / folder).rglob(pattern)) if "/build/" not in str(f))
        _captions[framework] = set(re.findall(r"""\b[Vv]ariant\(\s*["']([^"']+)["']""", src)) | set(re.findall(r'<Variant name="([^"]+)"', src))
    return _captions[framework]
