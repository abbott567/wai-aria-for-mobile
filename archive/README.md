# Archive

Everything in the guide before it was reset on 21 November 2026, kept as a reference. Nothing here is maintained, and nothing here is part of the guide.

## Why it is kept

The guide was cut back to four attributes so that each could be finished properly. What was set aside took real work and will save effort when the other attributes, and later the roles, are brought back:

- the research into what each framework's API does;
- the wording of what to ask a developer for;
- listening notes and recordings from real devices;
- working code for 44 screens in six frameworks.

## How to treat it

**As unverified drafts.** The four pages that were tested properly by hand all turned up faults, some of them in what the page told developers to do. The other 40 pages have had no such test. Do not copy advice from here into the guide without testing it.

An archived page comes back one at a time, through the four points of "done" in the [README](../README.md#what-done-means-for-one-attribute), starting with the attribute's values.

## What is here

Everything is under [before-reset/](before-reset/), laid out as the repo was, so links between the old files still work.

| Folder or file | What it is |
| --- | --- |
| `before-reset/README.md`, `TODO.md` | The old front page and to-do list |
| `before-reset/dist/` | The generated pages: 21 attributes, 23 roles, an evidence page for each, six cheat sheets and the index |
| `before-reset/src/attributes/`, `src/roles/` | The data behind those pages, one folder per entry: what to ask for in each framework, ratings, listening notes, machine recordings and tests by hand |
| `before-reset/src/build.py`, `index.yaml`, `docs.yaml` | The script that generated the pages, and its settings |
| `before-reset/src/README.md`, `changing-things.md`, `reviewing.md`, `history.md`, `STATUS.md`, `other-observations.md` | The maintainer's docs. `history.md` is the full account of how the guide was made, and why things were decided as they were |
| `before-reset/src/sources/annotation-kit/` | Earlier notes on SwiftUI and Compose |
| `before-reset/src/apps/` | The apps' source as it was: all 44 screens for each framework, the in-app Guidance screens, the web page, and the recorders (`record.py`, the iPhone driver, the TalkBack walker, the OCR tool) |

## What is not here

The apps' project scaffolding: Xcode and Gradle project files, icons, build settings and the like, 134 files. The live apps in [apps/](../apps/) still have all of it. Only the source files that were cut down or removed were copied, so that editors and build tools do not find a second copy of each project.

The whole repo as it was, scaffolding included, is commit `5acb009` on the `restructure` branch.
