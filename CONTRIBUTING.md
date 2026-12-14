# Contributing

Thank you for wanting to improve this site. These are the rules for pull requests: they keep the site light, free and safe to publish, and they keep a clear record of who wrote what.

## What is welcome

- Corrections: typos, broken links, errors of fact in the project pages.
- Accessibility, performance and standards compliance.
- Improvements to the templates and the stylesheet.
- Italian translations of the project pages.

The articles are personal writing: to discuss one, or to point out a mistake in it, please open an issue rather than a pull request.

## What the site will not take

- JavaScript, web fonts, analytics, trackers, embeds or anything else that makes a visitor's browser contact another server.
- New tools or dependencies for building the site.
- Material whose licence is unknown or incompatible.

## Before you start

For anything larger than a small fix, open an issue first, so we can agree on the approach before you spend time on it.

## Rules for pull requests

1. **One intent per pull request.** Link the issue it addresses, if there is one.
2. **Work on a branch of your fork.** Name it as you like.
3. **Preview your change** with `zola serve` (see the [README](README.md)), in both a light and a dark colour scheme and on a narrow screen.
4. **State the licence of every new file.** Code (templates, stylesheet, configuration, scripts, workflows) is licensed under the GNU Affero General Public License, version 3 or any later version: new code files carry an SPDX header with your own copyright line, like the existing ones. Text and images are licensed under Creative Commons Attribution-ShareAlike 4.0 and are covered by [REUSE.toml](REUSE.toml). Material by someone else needs a compatible licence, an entry in REUSE.toml and a line on the acknowledgements page.
5. **Write English pages in British English** and Italian pages in `.it.md` files.
6. **Agree to the [Contributor Licence Agreement](CLA.md)**, once (see below).
7. **The checks must pass:** the licensing check and the build, and the agreement check.

## How pull requests are merged

The `main` branch is protected, for everyone, the maintainer included:

- nobody pushes to it directly, nobody rewrites its history and nobody can delete it;
- every change arrives through a pull request, after the checks have passed and every review conversation has been resolved;
- the maintainer merges, with a merge commit, so that every commit keeps its author;
- the branch of a merged pull request is deleted.

Every merge to `main` is published to the site within a few minutes.

## The Contributor Licence Agreement

You keep the copyright in what you contribute. The [agreement](CLA.md), governed by Italian law, gives the maintainer a broad, permanent, non-exclusive licence to use it, including the right to license it on other terms. Whatever is published stays available to everyone under the site's free licences, and the rights that Italian copyright law reserves to authors, such as moral rights and, for text and images, fair remuneration, stay with you. If you used artificial intelligence tools, say which parts in the pull request.

To agree, post this comment on your pull request, on a line of its own:

```
I have read the Contributor Licence Agreement, version 1.1, and I agree to it.
```

The check then turns green. You only need to do this once: when your pull request is merged, your agreement is recorded on the `cla-signatures` branch and covers your later pull requests too. Every author of every commit in a pull request must have agreed, so the e-mail address of each commit must be linked to a GitHub account.

## Conduct

Be kind, be precise, and assume good faith.
