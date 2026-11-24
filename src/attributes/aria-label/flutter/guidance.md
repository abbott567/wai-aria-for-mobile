---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web.

Wrap the element in `Semantics(label: ...)`. It becomes the iOS label and the Android content description. Wrap what is inside it in `ExcludeSemantics`, so that the label is the only name the element has.

## An icon with no text

VoiceOver announces "Search, button". TalkBack announces "Search, button, double tap to activate".

{{ do }}

## Visible text replaced

VoiceOver announces "Close, button". TalkBack announces "Close, button, double tap to activate". Neither reads the "X".

{{ do }}

## Labels read in an American accent

On a Pixel set to British English, TalkBack read the label "Search" in an American accent, and its own words, "button, double tap to activate", in the phone's British voice. This was heard on 20 November 2026, and happens on every screen of the test app. Like a new Flutter app, the test app does not list the languages it supports, so Flutter treats it as American English. TalkBack reads each element in the language it is given, so the app's labels and TalkBack's own words can come out in different accents. Listing the app's languages, with their region, is the likely fix.

## Docs

- [Flutter: Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)
- [Flutter: SemanticsProperties.label](https://api.flutter.dev/flutter/semantics/SemanticsProperties/label.html)
- [Flutter: ExcludeSemantics](https://api.flutter.dev/flutter/widgets/ExcludeSemantics-class.html)
- [Why TalkBack keeps switching accents](https://www.craigabbott.co.uk/blog/2026/why-talkback-keeps-switching-accents/)
