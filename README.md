# utkarsh-alt-investments — Claude Code plugin marketplace

A single-plugin marketplace hosting **`india-alt-investments-research`**: a transferable Indian
alternatives-sleeve research agent covering **Metals** (gold/silver: SGB/ETF/physical/MCX),
**Debt** (G-Secs & SDLs, corporate bonds & credit, debt funds), and **Emerging Natural Resources**
(a live global scan of upcoming resource themes — lithium, rare earths, uranium, copper, hydrogen,
carbon credits, water, etc. — mapped to instrument availability in India and the means to invest:
domestic proxy / international FoF / LRS / GIFT City / MCX). Free-source backbone
(RBI/CCIL/FBIL/AMFI/IBJA/MCX/WGC/NSE/rating agencies + live web research) with optional DPAPI-secured
Value Research / Trendlyne logins. Emits a structured per-subject artifact for downstream agents.

## Install (recipient)

```text
/plugin marketplace add <github-user>/india-alt-investments-plugin
/plugin install india-alt-investments-research@utkarsh-alt-investments
```

Then run `/alt-onboard` once. Paid-platform setup is optional — the agent works on free sources
immediately.

## Repo layout

```
india-alt-investments-plugin/
├── .claude-plugin/
│   └── marketplace.json          # marketplace manifest (lists the plugin)
└── india-alt-investments-research/
    ├── .claude-plugin/plugin.json
    ├── agents/india-alt-investments-research.md
    ├── commands/alt-onboard.md
    └── scripts/{iai-store-credential.ps1, iai-login.ps1, iai_fetch.py, requirements.txt}
```

See `india-alt-investments-research/README.md` for the source model, cross-agent boundary, security model, and setup.
