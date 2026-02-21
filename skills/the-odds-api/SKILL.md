---
name: the-odds-api
description: Use when the user asks about sports odds, betting lines, point spreads, moneylines, over/unders, game scores, upcoming events, or live bookmaker data. Also use when listing available sports or checking what markets exist. Fetch data immediately with curl — do not write code for the user to run.
---

# The Odds API

## Overview

Fetch live sports odds, scores, and betting markets directly via `curl`. Always retrieve data immediately — never write a script for the user to run later.

**Base URL:** `https://api.the-odds-api.com/v4`

## Setup Check (Always First)

Before any API call, verify the key is set:

```bash
: "${THE_ODDS_API_KEY:?ERROR: Set THE_ODDS_API_KEY in your shell environment first}"
```

If unset, tell the user: `export THE_ODDS_API_KEY='your_key'` — then stop. Do not prompt for the key inline or hardcode a placeholder.

## OpenClaw Response Contract

For OpenClaw responses, use this fixed output shape:
1. **Intent:** One short line confirming sport + request type.
2. **Data Summary:** Key result snapshot (games/markets/books found).
3. **Top 3 Actionable Lines:** Three concise bullets with the most decision-useful odds/scores.
4. **Quota Note:** Include cost/credit impact when applicable.

If THE_ODDS_API_KEY is unset: stop and return setup command.

## Quick Reference — The 4 Main Endpoints

| Intent | Endpoint | Quota |
|---|---|---|
| List available sports | `/sports` | Free |
| Get odds for a sport | `/sports/{sport}/odds` | 1/region |
| Get live/recent scores | `/sports/{sport}/scores` | 1 |
| List upcoming games | `/sports/{sport}/events` | Free |

**Do not use `/historical/`** unless the user explicitly asks — it costs **10x quota**.

## Clarification Policy

Ask one clarifying question only when request inputs are ambiguous (sport, market, or timeframe).  
If the user request is sufficiently clear, fetch immediately with no extra questions.  
Do not call /historical/ without explicit user confirmation.

## Sport Keys (Common)

| Sport | Key |
|---|---|
| NFL | `americanfootball_nfl` |
| College Football | `americanfootball_ncaaf` |
| NBA | `basketball_nba` |
| MLB | `baseball_mlb` |
| NHL | `icehockey_nhl` |
| Premier League | `soccer_epl` |
| Champions League | `soccer_uefa_champs_league` |
| MLS | `soccer_usa_mls` |
| Tennis (ATP) | `tennis_atp_french_open` |

Not sure of the key? Fetch the list first:
```bash
curl -s "https://api.the-odds-api.com/v4/sports?apiKey=$THE_ODDS_API_KEY" | jq '.[] | select(.active==true) | {key, title}'
```

## Core Fetch Patterns

### Get Odds
```bash
curl -s "https://api.the-odds-api.com/v4/sports/americanfootball_nfl/odds?apiKey=$THE_ODDS_API_KEY&regions=us&markets=h2h&oddsFormat=american" \
  | jq '.[] | {game: "\(.home_team) vs \(.away_team)", time: .commence_time, books: [.bookmakers[] | {bk: .key, odds: [.markets[].outcomes[] | {team: .name, price: .price}]}]}'
```

### Get Scores
```bash
curl -s "https://api.the-odds-api.com/v4/sports/basketball_nba/scores?apiKey=$THE_ODDS_API_KEY&daysFrom=1" \
  | jq '.[] | {game: "\(.home_team) vs \(.away_team)", scores: .scores, completed: .completed}'
```

### List Upcoming Events (no quota cost)
```bash
curl -s "https://api.the-odds-api.com/v4/sports/soccer_epl/events?apiKey=$THE_ODDS_API_KEY" \
  | jq '.[] | {game: "\(.home_team) vs \(.away_team)", time: .commence_time}'
```

## Key Parameters

| Parameter | Values | Notes |
|---|---|---|
| `regions` | `us`, `uk`, `eu`, `au` | Use `uk`/`eu` for soccer |
| `markets` | `h2h`, `spreads`, `totals` | `h2h` includes draw for soccer |
| `oddsFormat` | `american`, `decimal` | Use `decimal` for UK/EU |

## Common Mistakes

| Mistake | Fix |
|---|---|
| Writing a Python script instead of fetching | Use `curl` + `jq` directly — fetch now |
| Using `YOUR_API_KEY` placeholder | Always use `$THE_ODDS_API_KEY` |
| Calling `/historical/` without warning | Warn user: 10x quota cost, then confirm |
| Guessing sport key | Check `/v4/sports` list first |
| Using `regions=uk` for US sports | Use `regions=us` for NFL/NBA/MLB/NHL |

See `api-reference.md` for all 9 endpoints, full parameter lists, response field definitions, and quota header tracking.
