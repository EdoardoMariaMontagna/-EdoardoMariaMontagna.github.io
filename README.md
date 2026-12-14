# Edoardo Maria Montagna

The source of my personal site, <https://edoardomariamontagna.github.io>: a showcase of the free software I work on and, before long, the home of my articles.

## Principles

- **Static and light.** Plain HTML and one small stylesheet. No JavaScript, no web fonts, no trackers, no cookies and no requests to anyone else's server.
- **Open standards.** Semantic HTML, Atom feeds (RFC 4287), a sitemap, schema.org metadata, microformats2 (`h-card`, `h-entry`) and machine-readable licensing ([REUSE](https://reuse.software)).
- **Free software, portable.** It is built with [Zola](https://www.getzola.org) (EUPL-1.2), a single program with no dependencies. The output is a folder of files that any web server can serve, so the site can move to a server of my own by changing one line: see [docs/self-hosting.md](docs/self-hosting.md).

## Writing an article

Create a Markdown file in `content/articles/`. English is the default language; for Italian, add `.it` before the extension. A translation keeps the same file name, so `my-article.md` and `my-article.it.md` link to each other.

```toml
+++
title = "The title"
description = "One sentence for search engines, feeds and link previews."
date = 2027-01-15
# updated = 2027-02-01
[taxonomies]
tags = ["free software"]
+++

The text, in Markdown.
```

Add `draft = true` to keep an article out of the build. Preview with `zola serve` and open <http://127.0.0.1:1111>.

## Adding a project

Create a Markdown file in `content/projects/` with `title`, `description`, `weight` (its place in the list) and the `[extra]` fields used by the existing projects.

## Building

```sh
zola serve   # live preview
zola build   # the site, in public/
```

Every push to `main` is built and published to GitHub Pages by [the Site workflow](.github/workflows/site.yml), which also checks that every file states its copyright and licence.

## Contributing

Improvements are welcome through pull requests: see [CONTRIBUTING.md](CONTRIBUTING.md). Contributors agree to the [Contributor Licence Agreement](CLA.md) once, by posting a comment.

## Licences

- **Text and images** (articles, project pages, documentation, the favicon) are licensed under [Creative Commons Attribution-ShareAlike 4.0 International](LICENSES/CC-BY-SA-4.0.txt) (CC BY-SA 4.0).
- **Everything else** (templates, stylesheet, configuration, scripts, workflows) is licensed under the [GNU Affero General Public License, version 3 or any later version](LICENSES/AGPL-3.0-or-later.txt) (AGPL-3.0-or-later).

Every file states which applies, either in its own header or in [REUSE.toml](REUSE.toml).

Copyright © 2025–2026 Edoardo Maria Montagna.
