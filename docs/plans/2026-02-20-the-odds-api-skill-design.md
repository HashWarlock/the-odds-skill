# The Odds API Skill — Design Document
Date: 2026-02-20

## Overview

A Claude Code skill (`the-odds-api`) that teaches Claude to fetch live sports
odds, scores, and betting market data directly via `curl` — no MCP server
required. Claude becomes a real-time sports data assistant.

## What It Is

- **Type:** Reference + Technique skill (not MCP, not a dev-workflow guide)
- **Distribution:** Personal skill (`~/.claude/skills/the-odds-api/`) with
  plugin manifest for marketplace distribution
- **Auth:** `$THE_ODDS_API_KEY` environment variable

## Trigger Conditions

Claude loads and applies this skill when a user:
- Asks about sports odds, betting lines, point spreads, or moneylines
- Wants live game scores or upcoming events
- Asks which sports or bookmakers are available
- Requests data from any sportsbook/odds aggregator

## What It Does NOT Handle

- Historical odds analysis (10x quota cost — out of scope)
- Placing bets (read-only API)
- Building a full sports app (development task, not data retrieval)

## Core Pattern

### Environment Check (always first)
```bash
: "${THE_ODDS_API_KEY:?Set THE_ODDS_API_KEY in your environment}"
```

### The 4 Primary Endpoints

| User Intent | Endpoint | Quota Cost |
|---|---|---|
| List available sports | `GET /v4/sports` | Free |
| Get odds for a sport | `GET /v4/sports/{sport}/odds` | 1/region |
| Get live/recent scores | `GET /v4/sports/{sport}/scores` | 1 |
| List upcoming events | `GET /v4/sports/{sport}/events` | Free |

### Default Parameters
- `oddsFormat=american` (US default, switchable to `decimal`)
- `regions=us` (for odds endpoint)
- `markets=h2h` (head-to-head moneyline, most common)

### Example curl Pattern
```bash
curl -s "https://api.the-odds-api.com/v4/sports?apiKey=$THE_ODDS_API_KEY" \
  | jq '.[] | select(.active==true) | {key: .key, title: .title}'
```

## File Structure

```
the-odds-api/
  SKILL.md          # Triggers, env check, quick reference table, common mistakes
  api-reference.md  # All 9 endpoints, full params, response shapes, quota costs
```

### SKILL.md Target
- <500 words
- CSO-optimized frontmatter description
- Quick reference table: 4 key endpoints + common sport keys
- Common mistakes section

### api-reference.md Target
- All 9 endpoints with full param documentation
- Trimmed example responses
- Quota cost table
- Response header tracking (remaining credits)

## Common Sport Keys (Quick Reference)
- `americanfootball_nfl`
- `basketball_nba`
- `baseball_mlb`
- `icehockey_nhl`
- `soccer_epl`
- `tennis_atp_french_open`

## Build Process

Follow `superpowers:writing-skills` TDD workflow:
1. **RED:** Write pressure test scenarios, verify Claude fails without skill
2. **GREEN:** Write minimal `SKILL.md` + `api-reference.md` to pass scenarios
3. **REFACTOR:** Close loopholes, plug rationalization gaps, re-test

## Success Criteria

- Claude correctly identifies trigger conditions and loads the skill
- Claude checks for `$THE_ODDS_API_KEY` before any API call
- Claude selects the right endpoint for the user's intent
- Claude presents data in a readable format (not raw JSON)
- Claude respects quota — avoids historical endpoints unless explicitly asked
