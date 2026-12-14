+++
title = "FOSSberg Terminal"
description = "A free, local-first trading desk: a patch set that follows every Fincept Terminal release and removes what is not free."
weight = 1

[extra]
status = "Pre-alpha"
stack = ["C++20", "Qt 6", "Python", "Flatpak"]
languages = ["C++", "Python"]
licence = "AGPL-3.0-or-later"
started = "December 2026"
repo = "https://github.com/EdoardoMariaMontagna/fossberg-terminal"
+++

FOSSberg Terminal follows every release of [Fincept Terminal](https://github.com/Fincept-Corporation/FinceptTerminal) and progressively removes the parts that are not free software, the parts that phone home and the parts that tie users to a single vendor's cloud. It is to Fincept Terminal what ungoogled-chromium is to Chromium: not a hard fork, but a set of small, reviewable patches applied to each upstream release.

Power users should be able to bring their own broker accounts, data sources, databases and AI models into one familiar, local interface, and to control, inspect and change it with nothing in between.

## Principles

- **No account.** The terminal starts and works without signing in to anything.
- **No phone-home.** No telemetry, no usage reports, no identifying headers.
- **No centre.** The project runs no server of its own, and never will.
- **Free software only** in the default build, every component built from its source.
- **Nobody can close it.** There is no CLA and no copyright assignment: contributors keep their copyright, so no single party, the founder included, can take the code proprietary.

## How it works

Tooling prunes the files that must not ship, replaces vendor domains with unresolvable ones under `.invalid` so that anything the patches miss fails closed, pins every download by SHA-256, publishes a CycloneDX bill of materials, scans every upstream file for its licence and fails the build when upstream adds binaries, minified files or vendor endpoints.

The patch-set tooling is in place; the first free build is under way.
