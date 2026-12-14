+++
title = "Acknowledgements"
description = "This site is made only of free software and open standards. Thank you to everyone who writes and looks after them."
template = "plain.html"
+++

Every component of the site is listed below, with what it does here and its licence. Everything else, the templates, the stylesheet, the favicon and the text, is written for this site: text and images are licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), everything else under the [GNU AGPL, version 3 or later](https://www.gnu.org/licenses/agpl-3.0.html).

## In the pages you read

| Component | What it does here | Licence |
|---|---|---|
| [GitHub Light and GitHub Dark](https://github.com/primer/github-vscode-theme), colour themes by GitHub, from the [Shiki collection](https://github.com/shikijs/textmate-grammars-themes) | The colours of code examples | MIT |
| The fonts of your own device | All the text: the site sends no fonts | — |

## Building the site

| Component | What it does here | Licence |
|---|---|---|
| [Zola](https://www.getzola.org) 0.23.6 | Turns the Markdown and the templates into the site | EUPL-1.2 (code written before version 0.22: MIT) |
| [Tera](https://github.com/Keats/tera) 2, with tera-contrib | The template language | MIT |
| [pulldown-cmark](https://github.com/pulldown-cmark/pulldown-cmark) | Reads Markdown | MIT |
| [Giallo](https://github.com/getzola/giallo) | Highlights code | EUPL-1.2 |
| [minify-html](https://github.com/wilsonzlin/minify-html) | Makes every page smaller | MIT |
| [Jiff](https://github.com/BurntSushi/jiff) | Handles dates | MIT or Unlicense |
| [ICU4X](https://github.com/unicode-org/icu4x), with [Unicode CLDR](https://cldr.unicode.org) data | Writes dates in English and in Italian | Unicode-3.0 |

These are the parts of Zola that shape this site; its [full list of dependencies](https://github.com/getzola/zola/blob/v0.23.6/Cargo.lock) is longer.

## Checking and publishing

| Component | What it does here | Licence |
|---|---|---|
| [REUSE](https://github.com/fsfe/reuse-tool), through the [REUSE action](https://github.com/fsfe/reuse-action), by the Free Software Foundation Europe | Checks that every file states its copyright and licence | GPL-3.0-or-later (some parts: Apache-2.0, CC0-1.0, CC-BY-SA-4.0) |
| [actions/checkout](https://github.com/actions/checkout), [actions/upload-pages-artifact](https://github.com/actions/upload-pages-artifact) and [actions/deploy-pages](https://github.com/actions/deploy-pages) | Fetch the source and publish the site | MIT |
| [GitHub CLI](https://github.com/cli/cli) and [jq](https://github.com/jqlang/jq) | Check and record the contributor licence agreements | MIT |
| GitHub Actions and GitHub Pages | Run the checks and host the site | A service, not free software: the only part of the site that is not free. The site can move to any server: see [how](https://github.com/EdoardoMariaMontagna/EdoardoMariaMontagna.github.io/blob/main/docs/self-hosting.md). |

## Licence texts

| Text | Licence |
|---|---|
| GNU Affero General Public License, version 3, by the Free Software Foundation | Verbatim copies may be made and shared by everyone |
| Creative Commons Attribution-ShareAlike 4.0 International | The legal code is dedicated to the public domain (CC0) |

## Open standards

| Standard | What it does here | Licence |
|---|---|---|
| [HTML Living Standard](https://html.spec.whatwg.org), WHATWG | The structure of every page | CC BY 4.0 |
| [The Atom Syndication Format](https://www.rfc-editor.org/rfc/rfc4287), RFC 4287, IETF | The feeds | IETF Proposed Standard |
| [schema.org](https://schema.org) | Describes the author, the projects and the articles to search engines | CC BY-SA 3.0 |
| [microformats2](https://microformats.org/wiki/microformats2) | Marks up the author and the articles for the IndieWeb | Not stated on the specification |
| [The Open Graph protocol](https://ogp.me) | Link previews | Open Web Foundation Agreement 0.9 |
| [REUSE Specification](https://reuse.software/spec/), FSFE | Machine-readable copyright and licensing | CC BY-SA 4.0 |
