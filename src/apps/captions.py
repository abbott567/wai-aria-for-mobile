"""The captions the six test apps draw above their examples, such as "Use Toggle".

A caption is the app's own label for an example. It is text on the screen, so a screen reader reads it as it
passes, but it is no part of the component under test, and a recording is of what the components themselves
announce. record.py saves a caption as a comment, "# Use Toggle", that names the example below it, and build.py
refuses a walk that has one as if it had been announced. Both read them from here, and this reads them from the apps' own source, so there is no second list to keep.
"""
import re
from pathlib import Path

APPS = Path(__file__).parent
# framework -> the folder under src/apps/ and the files in it where its captions are written
CAPTION_SOURCES = {"swiftui": ("ios/SwiftUI", "*.swift"), "uikit": ("ios/UIKit", "*.swift"),
                   "compose": ("android/app/src/main", "*.kt"), "views": ("android/views/src/main", "*.kt"),
                   "react-native": ("react-native", "entries.tsx"), "flutter": ("flutter/lib", "entries.dart")}
_captions = {}


def captions(framework):
    """The captions one app draws above its examples. The web reference has none."""
    if framework not in CAPTION_SOURCES:
        return set()
    if framework not in _captions:
        folder, pattern = CAPTION_SOURCES[framework]
        src = "".join(f.read_text() for f in sorted((APPS / folder).rglob(pattern)) if "/build/" not in str(f))
        _captions[framework] = set(re.findall(r"""\b[Vv]ariant\(\s*["']([^"']+)["']""", src)) | set(re.findall(r'<Variant name="([^"]+)"', src))
    return _captions[framework]
