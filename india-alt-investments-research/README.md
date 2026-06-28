# India Alternative-Investments Research (Claude Code plugin)

A **transferable** Indian alternatives-sleeve research agent. It covers:

- **Metals** — gold & silver (monetary/hedge) via SGB, ETF, physical, MCX futures.
- **Debt** — G-Secs & SDLs (sovereign), corporate bonds & credit, debt mutual funds.
- **Emerging Natural Resources** — a **live global scan** of upcoming resource themes (lithium,
  rare earths, uranium, copper, hydrogen, carbon credits, water, helium, potash, etc.), mapped to
  **instrument availability in India** and the **means to invest** (domestic proxy / international
  FoF / LRS direct / GIFT City / MCX), with the real regulatory frictions (SEBI overseas-FoF caps,
  LRS $250k + 20% TCS, Schedule FA).

It emits a **structured per-subject artifact** that downstream agents (allocation, risk,
execution) parse, applying four lenses — **valuation & relative value, income & yield/carry,
risk & credit, allocation & diversification** — plus, for natural resources, **discovery → India
availability → route-to-invest.** It ships with **no credentials and no holdings** and is fully
useful at **zero paid subscriptions**.

## Source model — free backbone, paid optional

- **Debt:** RBI (rate cycle, G-Sec yields, auctions, SGB), CCIL/FBIL (G-Sec/SDL levels, benchmarks),
  AMFI (debt-fund NAVs), NSE/BSE corporate-bond data, CRISIL/ICRA/CARE public rating pages. (free)
- **Metals:** IBJA (gold/silver rates), MCX (futures), World Gold Council, RBI (SGB), AMFI (ETF NAVs). (free)
- **Natural Resources:** live **web research** for global theme discovery; NSE/BSE & screener.in for Indian
  listed proxies; AMFI for thematic/international FoFs; MCX for tradable commodities; RBI/SEBI for LRS &
  overseas-investment rules; GIFT-City/IFSC exchange pages. (free)
- **Optional paid:** Value Research (debt-fund credit/duration, ratings), Trendlyne (gold/commodity & bond
  screeners, DVM/broker views for any Indian-listed resource proxy).

## Cross-agent boundary

This agent owns the **theme, instrument selection, and allocation role**. Deep single-name equity
fundamentals (e.g. a specific listed proxy stock) route to the **india-equity-research-analyst** agent and
are consumed via its structured block — not duplicated here.

## What's inside

| Path | Purpose |
|---|---|
| `agents/india-alt-investments-research.md` | The research agent (per-sleeve methodology, output schema, memory rules). |
| `commands/alt-onboard.md` | `/alt-onboard` — first-time setup. |
| `scripts/iai-store-credential.ps1` | **You** run this to store a paid-platform password (DPAPI, interactive). |
| `scripts/iai-login.ps1` | Decrypts in-process, logs in, returns data only. The agent calls this. |
| `scripts/iai_fetch.py` | Playwright login + scrape (Value Research / Trendlyne). Selectors marked `# VERIFY`. |

## Security model (only relevant if you add paid platforms)

- Passwords are **never** stored in agent memory or pasted into chat. Memory holds only a
  non-secret pointer (platform, username, cred-file path).
- Passwords are encrypted with **Windows DPAPI** (`iai-store-credential.ps1`), scoped to your
  Windows user + machine, under
  `%USERPROFILE%\.claude\agent-memory\india-alt-investments-research\secrets\`.
- At login, `iai-login.ps1` decrypts in-process and passes the secret to Python via an
  **environment variable** (not argv), so it never appears in stdout, the process list, or the
  agent's context window. The agent only sees the returned **data**.

## Use it

- Run `/alt-onboard` once.
- Then ask the `india-alt-investments-research` agent, e.g.
  *"Should I add to gold/SGB now?"*, *"Review my G-Sec + corporate-bond duration & credit risk"*, or
  *"What's the best way to get uranium / lithium exposure from India?"* It returns a structured JSON block
  (incl. India access grade + route-to-invest for natural resources) plus a short human summary.

## One-time setup — only if you configure paid platforms (Windows)

```powershell
pip install playwright
python -m playwright install chromium
powershell -File ".\scripts\iai-store-credential.ps1" -Platform valueresearch -Username you@example.com -LoginUrl https://www.valueresearchonline.com/login/
```
Then verify the `# VERIFY` login selectors in `scripts/iai_fetch.py` once against the live site.

## Note on terms of service

Paid platforms are *your* accounts and *your* authorization. Automated login may be restricted by a
platform's terms — confirm that's acceptable before enabling it. Free government/exchange sources carry
no such login.
