#!/usr/bin/env python3
"""Write the reader's pages in dist/ from the sources in src/ and the test apps in apps/.

  python3 src/build.py           write dist/
  python3 src/build.py --check   write nothing; exit 1 if dist/ is out of date or a check fails

The sources are plain Markdown, edited directly. This script only fills in what would otherwise be typed in more
than one place:

  what                      written once in                             printed on
  "On the web" line         <attribute>/attribute.md   (web:)           the attribute's page and its six framework pages
  rating                    <attribute>/<framework>/guidance.md (rating:)  that page, the attribute's page, the index
  dates of the results      each results file          (date:)          the tables of results
  "Do" and "Don't" code     the test app, between its markers           the framework's page, with a link to the lines
  when it was finished      <attribute>/attribute.md   (finished:)      the index

In a guidance.md, a line that is only {{ do }} or {{ dont }} is replaced by the code the framework's test app has
between the markers for the example that section is named after:

    // example: Visible text replaced
    ...
    // end example

An example may have more than one marked part in a file, such as its state and then its control. They are joined in
order. A line that ends  // hide  is left out. {{ do "Another caption" }} takes the code of a different example.

Python 3.9 or later, and nothing but the standard library.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "src" / "attributes"
DIST = ROOT / "dist" / "attributes"
APPS = ROOT / "apps"
APPT = "https://github.com/appt-org/accessibility-code-examples/tree/main/"

# The six frameworks: the folder name, which is the key everywhere, and the name printed on the pages.
FRAMEWORKS = [("uikit", "UIKit"), ("swiftui", "SwiftUI"), ("android-views", "Android Views"),
              ("jetpack-compose", "Jetpack Compose"), ("react-native", "React Native"), ("flutter", "Flutter")]
NAMES = dict(FRAMEWORKS)
RATINGS = ["Exact", "Similar", "Workaround", "None"]

# The nine places tested, in the order the attribute's page lists them: the results file, its framework's folder, and
# how the place is described.
PLACES = [("web", "web", "Web, macOS, Safari, VoiceOver"),
          ("swiftui", "swiftui", "iOS, SwiftUI, VoiceOver"),
          ("uikit", "uikit", "iOS, UIKit, VoiceOver"),
          ("react-native-ios", "react-native", "iOS, React Native, VoiceOver"),
          ("flutter-ios", "flutter", "iOS, Flutter, VoiceOver"),
          ("jetpack-compose", "jetpack-compose", "Android, Jetpack Compose, TalkBack"),
          ("android-views", "android-views", "Android, Android Views, TalkBack"),
          ("react-native-android", "react-native", "Android, React Native, TalkBack"),
          ("flutter-android", "flutter", "Android, Flutter, TalkBack")]

# Where each app keeps its attributes, and the language its code is printed as. Every app has one file for each
# attribute, named after it, apart from the web page, which has one section for each.
APP_FILES = {"uikit": ("uikit/Attributes", "swift"),
             "swiftui": ("swiftui/Attributes", "swift"),
             "android-views": ("android-views/src/main/java/uk/co/craigabbott/a11yprobe/views/attributes", "kotlin"),
             "jetpack-compose": ("jetpack-compose/src/main/java/uk/co/craigabbott/a11yprobe/compose/attributes", "kotlin"),
             "react-native": ("react-native/attributes", "tsx"),
             "flutter": ("flutter/lib/attributes", "dart"),
             "web": ("web/index.html", "html")}

# An app's own helpers are for captions, layout and styling, and must not be named inside an example, because a
# reader's app does not have them. These are the patterns that give one away.
HELPERS = {"uikit": r"\b(caption|text|row|styled|arrow)\(",
           "swiftui": r"\bCaption\(",
           "android-views": r"\b(caption|row|styled|arrow|dp)\(|\bcontext\.text\(",
           "jetpack-compose": r"\bCaption\(",
           "react-native": r"<(Caption|Row)\b|\{featured\}",
           "flutter": r"\b(Caption|Stack12|row)\(|\bfeatured\b",
           "web": r"$^"}

# The few names from an app that are allowed inside an example. Where one is in the code on a page, the page says
# what it is: the text to look for in the code, and the sentence about it.
ALLOWED = {"flutter": ("flutter/lib/parts.dart", [
               ("Pill(", "`Pill` is the test app's own tappable box, standing where your own widget would be. It gives the screen reader its text and a tap, with no role or state"),
               ("textStyle", "`textStyle` is the app's text size and colour")]),
           "react-native": ("react-native/parts.tsx", [
               ("styles.", "`styles` is the test app's style sheet"),
               ("{star}", "`star` is the app's star image, `star.png`")])}

MONTHS = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October",
          "November", "December"]
NUMBERS = ["zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven", "twelve"]

errors, warnings, hidden_lines = [], [], []


def rel(path):
    return str(Path(path).relative_to(ROOT))


def fail(where, message):
    errors.append(f"{where}: {message}")


# ---- reading the sources ------------------------------------------------------------------------------------------

def front_matter(path):
    """A file's front matter as a dict, and the rest of it."""
    text = path.read_text()
    m = re.match(r"---\n(.*?)\n---\n", text, re.S)
    if not m:
        fail(rel(path), "has no front matter")
        return {}, text
    values = {}
    for line in m.group(1).splitlines():
        key, sep, value = line.partition(": ")
        if not sep:
            fail(rel(path), f"front matter line is not 'key: value': {line!r}")
        values[key] = value.strip()
    return values, text[m.end():].strip("\n")


def sections(body):
    """The text before the first '## ' heading, then each heading with the text under it. Code blocks are skipped."""
    parts, heading, lines, fenced = [], None, [], False
    for line in body.split("\n"):
        if line.startswith("```"):
            fenced = not fenced
        if line.startswith("## ") and not fenced:
            parts.append((heading, "\n".join(lines).strip("\n")))
            heading, lines = line[3:].strip(), []
        else:
            lines.append(line)
    parts.append((heading, "\n".join(lines).strip("\n")))
    return parts


def day(iso, long=False):
    """2026-11-23 as '23 Nov 2026', or as '23 November 2026'."""
    year, month, number = iso.split("-")
    name = MONTHS[int(month) - 1]
    return f"{int(number)} {name if long else name[:3]} {year}"


# ---- the examples in the apps ----------------------------------------------------------------------------------

START = re.compile(r"^\s*(?://|\{/\*|<!--)\s*example:\s*(.+?)\s*(?:\*/\}|-->)?\s*$")
END = re.compile(r"^\s*(?://|\{/\*|<!--)\s*end example\s*(?:\*/\}|-->)?\s*$")
CAPTION = re.compile(r"""\b[Cc]aption\((["'])(.*?)\1\)|<Caption name="(.*?)" />|<p class="what">(.*?)</p>""")


class Example:
    """One example in one app: the lines of code between its markers, and where they are."""

    def __init__(self, path):
        self.path, self.parts = path, []       # parts: (first line number, last line number, lines of code)

    def code(self):
        blocks = []
        for _, _, lines in self.parts:
            indent = min(len(line) - len(line.lstrip()) for line in lines if line.strip())
            blocks.append("\n".join(line[indent:] if line.strip() else "" for line in lines))
        code = "\n\n".join(blocks)
        # An example that is one element of a list in the app ends with that list's comma.
        ended = [line for line in code.split("\n") if line.endswith(",") and not line.startswith((" ", "\t"))]
        if code.endswith(",") and len(ended) == 1:
            code = code[:-1]
        return code


def read_app_file(app, path, lines, first=0):
    """The examples marked in some lines of a file, by caption, and the captions the file shows, in order."""
    examples, shown, caption, start, block = {}, [], None, 0, []
    where = rel(path)
    for number, line in enumerate(lines, first + 1):
        if END.match(line):
            if caption is None:
                fail(f"{where}:{number}", "'end example' with no example open")
                continue
            while block and not block[0][1].strip():
                block.pop(0)
            while block and not block[-1][1].strip():
                block.pop()
            if not block:
                fail(f"{where}:{start}", f"the example {caption!r} is empty")
            else:
                example = examples.setdefault(caption, Example(path))
                example.parts.append((block[0][0], block[-1][0], [text for _, text in block]))
            caption = None
        elif START.match(line):
            if caption is not None:
                fail(f"{where}:{number}", f"an example opens before {caption!r} is closed")
            caption, start, block = START.match(line).group(1), number, []
        elif caption is not None:
            if re.search(r"//\s*hide\s*$", line):
                hidden_lines.append(f"{where}:{number}  {line.strip()}")
            else:
                if re.search(HELPERS[app], line):
                    fail(f"{where}:{number}", f"the example {caption!r} uses one of the app's own helpers: {line.strip()}")
                block.append((number, line))
        else:
            for m in CAPTION.finditer(line):
                shown.append(m.group(2) or m.group(3) or m.group(4))
    if caption is not None:
        fail(f"{where}:{start}", f"the example {caption!r} is never closed")
    for name in examples:
        if name not in shown:
            fail(where, f"has an example marked {name!r} but shows no caption with those words")
    for name in shown:
        if name not in examples:
            fail(where, f"shows the caption {name!r} but has no example marked with those words")
    return examples, shown


def read_apps(attributes):
    """For every app and attribute: the examples by caption, and the captions in the order the screen shows them."""
    found = {}
    for app, (place, _) in APP_FILES.items():
        path = APPS / place
        if app == "web":
            lines = path.read_text().split("\n")
            for attribute in attributes:
                opening = [i for i, line in enumerate(lines) if f'<section data-name="{attribute}"' in line]
                if len(opening) != 1:
                    fail(rel(path), f"should have one section for {attribute}, and has {len(opening)}")
                    continue
                closing = next(i for i in range(opening[0], len(lines)) if "</section>" in lines[i])
                found[app, attribute] = read_app_file(app, path, lines[opening[0]:closing], opening[0])
            continue
        files = {re.sub(r"[^a-z]", "", f.stem.lower()): f for f in path.iterdir() if f.is_file()}
        for attribute in attributes:
            file = files.pop(attribute.replace("-", ""), None)
            if file is None:
                fail(rel(path), f"has no file for {attribute}")
                continue
            found[app, attribute] = read_app_file(app, file, file.read_text().split("\n"))
        for file in files.values():
            fail(rel(file), "is not named after an attribute in src/attributes/")
    return found


def lines_link(example, start_dir):
    """'File.swift, lines 12 to 26', linked, with any further parts after it."""
    target = up(start_dir) + rel(example.path)
    links = []
    for i, (first, last, _) in enumerate(example.parts):
        words = f"line {first}" if first == last else f"lines {first} to {last}"
        anchor = f"#L{first}" if first == last else f"#L{first}-L{last}"
        links.append(f"[{example.path.name + ', ' if i == 0 else ''}{words}]({target}{anchor})")
    return " and ".join(links)


def up(directory):
    """The way back from a folder in dist/ to the top of the repo, as '../../'."""
    return "../" * len(Path(directory).relative_to(ROOT).parts)


# ---- the pages ------------------------------------------------------------------------------------------------

def generated(*sources):
    named = " and ".join(sources)
    return f"<!-- Generated by src/build.py from {named}. Edit {'those' if len(sources) > 1 else 'that'}, not this file. -->\n"


def results_table(attribute, places, folder):
    """The table of results for some of the nine places, with links as they are from a page in `folder`."""
    rows = ["| Platform | Results | Date |", "| --- | --- | --- |"]
    for stem, framework, platform in places:
        path = SRC / attribute / framework / "results" / f"{stem}.md"
        if not path.exists():
            continue
        values, _ = front_matter(path)
        for key in ("device", "date", "method"):
            if key not in values:
                fail(rel(path), f"front matter has no {key}")
        link = f"results/{stem}.md" if folder == framework else f"{framework}/results/{stem}.md"
        date = day(values["date"]) if re.fullmatch(r"\d{4}-\d\d-\d\d", values.get("date", "")) else "?"
        rows.append(f"| {platform} | [{link}]({link}) | {date} |")
    return "\n".join(rows)


def attribute_page(attribute, info, body, ratings, apps):
    source = rel(SRC / attribute / "attribute.md")
    parts = dict(sections(body)[1:])
    for heading in ("Why", "On mobile", "Values", "Test examples"):
        if heading not in parts:
            fail(source, f"has no '## {heading}' section")
            parts[heading] = ""
    cells = " | ".join(f"[{ratings.get(key, '?')}]({key}/README.md)" for key, _ in FRAMEWORKS)
    web = apps.get(("web", attribute))
    web_lines = ""
    if web and web[0]:
        first = min(part[0] for example in web[0].values() for part in example.parts)
        last = max(part[1] for example in web[0].values() for part in example.parts)
        page = up(DIST / attribute) + "apps/web/index.html"
        web_lines = f"\n\nOn the web page, these examples are at [index.html, lines {first} to {last}]({page}#L{first}-L{last})."
    out = [generated(source, "the pages beside it"),
           f"# `{attribute}`", "",
           "## Why", "", parts["Why"], "",
           "## Overview", "",
           f"**On the web:** {info.get('web', '?')}", "",
           f"**On mobile:** {parts['On mobile']}", "",
           "| " + " | ".join(name for _, name in FRAMEWORKS) + " |",
           "|" + " --- |" * len(FRAMEWORKS),
           f"| {cells} |", "",
           "## Values", "", parts["Values"], "",
           "## Test examples", "", parts["Test examples"] + web_lines, "",
           "## Developer guidance", "",
           "Each framework has its own page, with what to build for each test example, what the screen reader announces, and the rating:", ""]
    out += [f"- [{name}]({key}/README.md): {ratings.get(key, '?')}" for key, name in FRAMEWORKS]
    out += ["", "## Test results", "",
            "Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](tests.md), and what was announced in each place is in its results file.", "",
            "The tests cover screen readers only. Voice control has not been tested.", "",
            results_table(attribute, PLACES, None), ""]
    if info.get("earlier"):
        out += [info["earlier"], ""]
    if info.get("source"):
        out += [f"Source: [Appt {info['source']}]({APPT}{info['source']}).", ""]
    out += ["Back to [all attributes](../README.md).", ""]
    return "\n".join(out)


DIRECTIVE = re.compile(r'^\{\{ (do|dont)((?: "[^"]+")?) \}\}$')


def framework_page(attribute, key, info, rating, body, apps):
    name, folder = NAMES[key], DIST / attribute / key
    source = rel(SRC / attribute / key / "guidance.md")
    examples, shown = apps.get((key, attribute), ({}, []))
    language = APP_FILES[key][1]
    out, heading, fenced, used = [], None, False, []
    headings = []
    for line in body.split("\n"):
        if line.startswith("```"):
            fenced = not fenced
        if not fenced and line.startswith("## "):
            heading = line[3:].strip()
            headings.append(heading)
        m = None if fenced else DIRECTIVE.match(line)
        if not m and not fenced and line.startswith("{{"):
            fail(source, f"is not a directive the build knows: {line}")
        if not m:
            out.append(line)
            continue
        caption = m.group(2).strip(' "') or heading
        example = examples.get(caption)
        if example is None:
            fail(source, f"asks for the example {caption!r}, which the {name} app does not mark")
            continue
        code = example.code()
        used.append(code)
        out += ["Do:" if m.group(1) == "do" else "Don't:", f"```{language}", code, "```", "",
                f"In the test app: {lines_link(example, folder)}"]
    # Every example the app shows has a section here, in the same order.
    ours = [h for h in headings if h in shown]
    if ours != shown:
        fail(source, f"its sections {ours} are not the {name} app's captions {shown}")
    text = "\n".join(out)
    first, _, rest = text.partition("\n\n")
    # The names from the app that are in the code, said once, before the first example.
    if key in ALLOWED:
        file, notes = ALLOWED[key]
        said = [sentence for needle, sentence in notes if any(needle in code for code in used)]
        if said:
            link = f"[{Path(file).name}]({up(folder)}apps/{file})"
            note = "In the code below, " + ". ".join(said) + f". {'They are' if len(said) > 1 else 'It is'} in {link}."
            intro, mark, later = ("", "\n## ", rest[3:]) if rest.startswith("## ") else rest.partition("\n## ")
            rest = intro.rstrip("\n") + ("\n\n" if intro.strip() else "") + note + "\n" + mark + later
    page = [generated(source, f"the {name} test app"),
            f"# `{attribute}` in {name}", "",
            f"**On the web:** {info.get('web', '?')}", "",
            f"This page is the {name} part of the [`{attribute}` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every \"Do\" example below is the code in the {name} test app. What a screen reader announces is quoted from the [test results](#test-results).", "",
            f"**{rating}**: {first}", "",
            rest, "",
            "## Test results", "",
            "Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.", "",
            results_table(attribute, [p for p in PLACES if p[1] == key], key), "",
            f"Back to [`{attribute}`](../README.md).", ""]
    return "\n".join(page)


def tests_page(attribute, body):
    back = up(DIST / attribute)
    return "\n".join([
        generated(rel(SRC / attribute / "tests.md")),
        f"# Tests for `{attribute}`", "",
        "Do each test and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both sets, so every result can be compared like for like.", "",
        body, "",
        "## Logging the results", "",
        f"Log one file for each place tested, in the `results` folder of its framework in [src/attributes/{attribute}/]({back}src/attributes/{attribute}/), such as `flutter/results/`. The Mac's file goes in `web/results/`. To see a full example of a test file, see [CONTRIBUTING.md]({back}CONTRIBUTING.md#how-a-result-is-written-down).", "",
        "Log:", "",
        "1. The technical information in the frontmatter", "",
        "2. Each test as a heading", "",
        "3. What was announced, word-for-word", ""])


def index_page(done, all_ratings):
    source = SRC / "index.md"
    names = []
    for line in (ROOT / "src" / "aria-attributes.txt").read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            name, _, note = line.partition(" | ")
            names.append((name.strip(), note.strip()))
    for attribute in done:
        if attribute not in dict(names):
            fail(rel(SRC / attribute), "is not an attribute in src/aria-attributes.txt")
    ratings = ["| Attribute | " + " | ".join(name for _, name in FRAMEWORKS) + " |", "|" + " --- |" * (len(FRAMEWORKS) + 1)]
    for attribute in sorted(done):
        cells = " | ".join(f"[{all_ratings[attribute].get(key, '?')}]({attribute}/{key}/README.md)" for key, _ in FRAMEWORKS)
        ratings.append(f"| [`{attribute}`]({attribute}/README.md) | {cells} |")
    every = ["| Attribute | Status | Where |", "| --- | --- | --- |"]
    for name, note in names:
        where = f"[{name}/]({name}/README.md)" if name in done else note
        every.append(f"| `{name}` | {'Done' if name in done else 'Not started'} | {where} |")
    order = [f"{i}. `{attribute}`, done on {day(done[attribute]['finished'], long=True)}"
             for i, attribute in enumerate(in_order(done), 1)]
    blocks = {"ratings": "\n".join(ratings), "every-attribute": "\n".join(every), "order-of-work": "\n".join(order),
              "total": str(len(names)), "done": str(len(done)), "not-started": str(len(names) - len(done))}

    def fill(m):
        if m.group(1) not in blocks:
            fail(rel(source), f"is not something the build can fill in: {m.group(0)}")
            return m.group(0)
        return blocks[m.group(1)]
    return generated(rel(source), "the attributes beside it") + "\n" + re.sub(r"\{\{ ([a-z-]+) \}\}", fill, source.read_text())


def in_order(done):
    """The attributes that are done, in the order they were done."""
    return sorted(done, key=lambda a: (int(done[a].get("order", "0")), a))


# ---- checks ---------------------------------------------------------------------------------------------------

def check_captions(attribute, apps):
    """Every app shows the web page's examples, in its order. An app may show more, if they are mistakes."""
    web = apps.get(("web", attribute), ({}, []))[1]
    for key, name in FRAMEWORKS:
        shown = apps.get((key, attribute), ({}, []))[1]
        if [c for c in shown if c in web] != web:
            fail(f"apps ({name}, {attribute})", f"shows {shown}, where the web page shows {web}")
        for extra in [c for c in shown if c not in web]:
            if not extra.startswith("Don't"):
                fail(f"apps ({name}, {attribute})", f"shows {extra!r}, which the web page does not, and it is not a \"Don't\"")


def check_tests(attribute, body, apps):
    """The notes count the examples rightly, and each results file has the tests and the captions it should."""
    source = rel(SRC / attribute / "tests.md")
    parts = dict(sections(body)[1:])
    tests = {name: re.findall(r"^(\d+\. .*)$", parts.get(name, ""), re.M) for name in ("Mobile", "Web")}
    if not tests["Mobile"] or len(tests["Mobile"]) != len(tests["Web"]):
        fail(source, "the Mobile and Web sets should have the same number of tests, and at least one")
    web = apps.get(("web", attribute), ({}, []))[1]
    m = re.search(r"Every app has the same (\w+) examples.*?:\n\n((?:\d+\. .*\n+)+)", parts.get("Notes", "") + "\n", re.M)
    if not m:
        fail(source, "the notes should say 'Every app has the same N examples', with the list under it")
    else:
        listed = re.findall(r"^\d+\. (.*)$", m.group(2), re.M)
        if m.group(1) not in NUMBERS or NUMBERS.index(m.group(1)) != len(listed):
            fail(source, f"says the same {m.group(1)} examples, and lists {len(listed)}")
        if len(listed) != len(web) or not all(item.startswith(caption + ":") for item, caption in zip(listed, web)):
            fail(source, f"the examples in the notes should be the web page's, in order: {web}")
    for stem, framework, _ in PLACES:
        path = SRC / attribute / framework / "results" / f"{stem}.md"
        if not path.exists():
            fail(rel(path), "is missing: every attribute has a results file for each of the nine places")
            continue
        _, results = front_matter(path)
        app = "web" if framework == "web" else framework
        shown = apps.get((app, attribute), ({}, []))[1]
        found = sections(results)[1:]
        want = tests["Web" if framework == "web" else "Mobile"]
        if [heading for heading, _ in found] != want:
            fail(rel(path), f"its tests should be those in {source}, word for word: {want}")
        for heading, text in found:
            captions = re.findall(r"^### (.*)$", text, re.M)
            if captions and captions != shown:
                fail(rel(path), f"under '{heading}' the captions are {captions}, where the app shows {shown}")
            for line in text.split("\n"):
                ok = (not line.strip() or line.startswith(("### ", "- ", "> Note: "))
                      or line in ("*No announcement*", "*Not tested*", "*Not applicable*"))
                if not ok:
                    fail(rel(path), f"a line is not one of the kinds a results file has: {line!r}")


def spoken(text):
    return re.sub(r"[^a-z0-9 ]", "", text.lower()).strip()


def check_quotes(attribute, key, body):
    """Warn where a page quotes an announcement that is in none of its framework's results."""
    said = []
    for path in (SRC / attribute / key / "results").glob("*.md"):
        said += [spoken(line) for line in path.read_text().split("\n") if line.startswith(("- ", "> Note: "))]
    for heading, text in sections(re.sub(r"```.*?```", "", body, flags=re.S)):
        if heading == "Docs" or "current app does not show this" in text:
            continue
        for paragraph in text.split("\n\n"):
            if "not been tested in the current app" in paragraph:
                continue
            for m in re.finditer(r'(?:announces|announced|then|another,|and|TalkBack|VoiceOver)(?: only)? "([^"]+)"', paragraph):
                quote = spoken(m.group(1))
                if quote and not any(quote in line for line in said):
                    warnings.append(f"{rel(SRC / attribute / key / 'guidance.md')}: quotes \"{m.group(1)}\", which is in none of its results files")


def slug(heading):
    heading = re.sub(r"[`\"'’“”:.,()?!/]", "", heading.strip().lower())
    return re.sub(r"\s+", "-", heading)


def check_links(pages):
    """Every link from a page to a file in the repo leads somewhere, to a heading or a line that is there."""
    by_hand = [ROOT / "README.md", ROOT / "CONTRIBUTING.md", ROOT / "TODO.md", APPS / "README.md"]
    texts = {path: text for path, text in pages.items() if path.suffix == ".md"}
    texts.update({path: path.read_text() for path in by_hand})
    for path, text in texts.items():
        for m in re.finditer(r"\[[^\]]*\]\(([^)\s]+)\)", re.sub(r"```.*?```", "", text, flags=re.S)):
            url = m.group(1)
            if re.match(r"[a-z]+:", url):
                continue
            file, _, fragment = url.partition("#")
            target = (path.parent / file).resolve() if file else path
            if target in pages or target in texts:
                content = pages.get(target, texts.get(target))
            elif target.exists():
                content = target.read_text() if target.is_file() and fragment else ""
            else:
                fail(rel(path), f"links to {url}, which is not there")
                continue
            if not fragment:
                continue
            line = re.fullmatch(r"L(\d+)(?:-L(\d+))?", fragment)
            if line:
                if int(line.group(2) or line.group(1)) > len(content.split("\n")):
                    fail(rel(path), f"links to {url}, past the end of the file")
            elif target.suffix == ".md":
                if fragment not in {slug(h) for h in re.findall(r"^#+ (.*)$", content, re.M)}:
                    fail(rel(path), f"links to {url}, and there is no such heading")


def check_readme(done):
    """The table on the front page has the attributes that are done, with the days they were finished."""
    text = (ROOT / "README.md").read_text()
    rows = re.findall(r"^\| \[`(aria-[a-z]+)`\]\(([^)]+)\) \| ([^|]+?) \|$", text, re.M)
    want = [(a, f"dist/attributes/{a}/README.md", day(done[a]["finished"], long=True)) for a in in_order(done)]
    if rows != want:
        fail("README.md", f"its table of attributes should be {want}")
    m = re.search(r"^(\w+) attributes, each tested by hand", text, re.M)
    if m and m.group(1).lower() in NUMBERS and NUMBERS.index(m.group(1).lower()) != len(done):
        fail("README.md", f"says '{m.group(1)} attributes', and {len(done)} are done")


# ---- putting it together ----------------------------------------------------------------------------------------

def build():
    """Every file in dist/, by path, as it should be."""
    pages, done, all_ratings = {}, {}, {}
    attributes = sorted(p.name for p in SRC.iterdir() if p.is_dir())
    apps = read_apps(attributes)
    for attribute in attributes:
        folder = SRC / attribute
        info, body = front_matter(folder / "attribute.md")
        for key in ("web", "finished", "order"):
            if key not in info:
                fail(rel(folder / "attribute.md"), f"front matter has no {key}")
        if not re.fullmatch(r"\d{4}-\d\d-\d\d", info.get("finished", "")):
            fail(rel(folder / "attribute.md"), "finished should be a date like 2026-11-23")
            info["finished"] = "1970-01-01"
        done[attribute] = info
        check_captions(attribute, apps)
        ratings, guidance = {}, {}
        for key, name in FRAMEWORKS:
            values, text = front_matter(folder / key / "guidance.md")
            ratings[key] = values.get("rating", "?")
            if ratings[key] not in RATINGS:
                fail(rel(folder / key / "guidance.md"), f"rating should be one of {RATINGS}")
            guidance[key] = text
        all_ratings[attribute] = ratings
        pages[DIST / attribute / "README.md"] = attribute_page(attribute, info, body, ratings, apps)
        for key, _ in FRAMEWORKS:
            pages[DIST / attribute / key / "README.md"] = framework_page(attribute, key, info, ratings[key], guidance[key], apps)
            check_quotes(attribute, key, guidance[key])
        tests = (folder / "tests.md").read_text().strip("\n")
        pages[DIST / attribute / "tests.md"] = tests_page(attribute, tests)
        check_tests(attribute, tests, apps)
        for path in sorted(folder.glob("*/results/*.md")):
            pages[DIST / path.relative_to(SRC)] = path.read_text()
            if path.stem not in [stem for stem, framework, _ in PLACES if framework == path.parent.parent.name]:
                fail(rel(path), "is not one of the nine places tested")
    pages[DIST / "README.md"] = index_page(done, all_ratings)
    check_links(pages)
    check_readme(done)
    return pages


def main():
    check = sys.argv[1:] == ["--check"]
    if sys.argv[1:] and not check:
        sys.exit(__doc__)
    pages = build()
    stale = []
    existing = {p for p in DIST.rglob("*") if p.is_file()} if DIST.exists() else set()
    for path, text in pages.items():
        if not path.exists() or path.read_text() != text:
            stale.append(path)
    extra = sorted(existing - set(pages))
    for line in warnings:
        print("warning:", line)
    for line in errors:
        print("error:", line)
    if errors:
        sys.exit(f"{len(errors)} error{'s' if len(errors) != 1 else ''}. Nothing was written.")
    if check:
        for path in stale + extra:
            print("out of date:", rel(path))
        if stale or extra:
            sys.exit("dist/ is out of date. Run python3 src/build.py")
        print(f"dist/ is up to date: {len(pages)} files.")
        return
    for path in stale:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(pages[path])
    for path in extra:
        path.unlink()
    for folder in sorted((p for p in DIST.rglob("*") if p.is_dir()), reverse=True):
        if not any(folder.iterdir()):
            folder.rmdir()
    if hidden_lines:
        print(f"{len(hidden_lines)} lines in the apps are marked '// hide' and left out of the code on the pages:")
        for line in hidden_lines:
            print("  " + line)
    print(f"Wrote {len(stale)} of {len(pages)} files in dist/." + (f" Removed {len(extra)}." if extra else ""))


if __name__ == "__main__":
    main()
