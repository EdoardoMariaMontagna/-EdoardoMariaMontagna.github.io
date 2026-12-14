+++
title = "OpenBB + IBKR Platform"
description = "A self-hosted bridge between the OpenBB Platform and Interactive Brokers: one REST API and one MCP server, for people and for AI agents."
weight = 2

[extra]
status = "Beta"
stack = ["Python", "FastAPI", "OpenBB", "ib_async", "MCP"]
languages = ["Python"]
licence = "AGPL-3.0-only"
started = "August 2026"
repo = "https://github.com/EdoardoMariaMontagna/openbb-ibkr-platform"
releases = "https://github.com/EdoardoMariaMontagna/openbb-ibkr-platform/releases"
latest_release = "v.2026-11-21"
+++

The platform joins the [OpenBB Platform](https://github.com/OpenBB-finance/OpenBB) (market data, fundamentals, the economy and news from dozens of providers) with a live Interactive Brokers account, through TWS or IB Gateway, in a single FastAPI application.

The same application is served twice: as a REST API with its own documentation, and as an MCP server. Every endpoint, the live portfolio included, therefore becomes a tool that an AI agent such as Claude Code can call. It runs on your own machine, next to TWS or IB Gateway.

## Highlights

- Runs on both OpenBB release lines, 4.7 and 5.x, through one compatibility layer; continuous integration tests both.
- Joins OpenBB and IBKR data in its own analytics endpoints.
- Security first: the MCP server refuses to start where an upstream issue makes it unsafe, and requires authentication where it runs.
