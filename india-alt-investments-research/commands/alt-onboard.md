---
description: First-run setup for the India alt-investments research agent — interview, optional secure credential capture, and profile creation.
---

Run first-time onboarding for the **india-alt-investments-research** agent.

Do this:

1. Launch the `india-alt-investments-research` agent.
2. Have it check its memory for an existing `onboarding-profile`. If found, tell me I'm already set up and stop.
3. If not found, run the interview: ask which sleeves I want active — **Metals** (gold/silver: SGB/ETF/physical/MCX), **Debt** (G-Sec+SDL / corporate bonds & credit / debt funds), **Emerging Natural Resources** (live global scan of upcoming resource themes → India instrument availability → means to invest) — plus my objective (income / hedge / diversification / thematic growth), risk tolerance, whether I'll use the **LRS route** for direct global instruments or want India-domiciled only, and any current exposure.
4. **Paid platforms are OPTIONAL.** Ask whether I have **Value Research** and/or **Trendlyne**. For each I have, collect the **login URL + username**, then tell me to store the password securely **in my own terminal** (never in this chat) by running:
   ```
   powershell -File "${CLAUDE_PLUGIN_ROOT}/scripts/iai-store-credential.ps1" -Platform <valueresearch|trendlyne> -Username <my-login> -LoginUrl <url>
   ```
   If I have none, confirm the FREE backbone (RBI, CCIL/FBIL, AMFI, IBJA, MCX, World Gold Council, NSE/BSE, rating-agency public pages) — fully supported — and skip credential setup.
5. Confirm a web scraper/fetch capability is available for free public pages; if Python paid-login is wanted, confirm the one-time setup (`pip install playwright` + `python -m playwright install chromium`).
6. For any configured paid platform, verify the `iai-<platform>.cred` file exists under
   `%USERPROFILE%\.claude\agent-memory\india-alt-investments-research\secrets\` (existence only — do not read contents).
7. Write the non-secret `onboarding-profile` memory (active sleeves, objective, configured platforms = username + cred-file path only, water-basket watchlist, agreed output schema).

Never ask me to paste a password into the conversation.
