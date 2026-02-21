# The Odds API — Claude Code Plugin

A Claude Code skill that lets Claude fetch live sports odds, scores, and betting market data directly — no MCP server, no scripts to run. Just ask.

## What It Does

When you ask Claude about sports odds, it fetches live data immediately using `curl` against [The Odds API v4](https://the-odds-api.com/liveapi/guides/v4):

- **Live odds** — NFL, NBA, MLB, NHL, soccer (EPL, Champions League, MLS, and more)
- **Game scores** — live and recent results
- **Upcoming events** — what games are on today
- **Market data** — moneylines, spreads, totals across major bookmakers

## Requirements

An API key from [The Odds API](https://the-odds-api.com) (free tier available).

Set it in your environment:

```bash
export THE_ODDS_API_KEY='your_key_here'
```

Add to `~/.zshrc` or `~/.bashrc` to persist across sessions.

## Installation

### Via Claude Code Plugin System

```bash
/plugin install the-odds-api@your-marketplace
```

### Manual (Personal Skill)

```bash
git clone https://github.com/hashwarlock/the-odds-skill.git
ln -s $(pwd)/the-odds-skill/skills/the-odds-api ~/.claude/skills/the-odds-api
```

## Usage

Just ask Claude naturally:

- "What are the current NFL odds?"
- "Show me tonight's NBA lines"
- "Who's favored in the Chiefs game?"
- "What Premier League games are this weekend?"
- "Get the scores from yesterday's MLB games"

Claude will check for your API key, pick the right endpoint, fetch the data, and present it readably — no code required.

## Supported Sports

NFL, College Football, NBA, College Basketball, MLB, NHL, EPL, Champions League, La Liga, Bundesliga, Serie A, Ligue 1, MLS, ATP Tennis, PGA Golf, UFC/MMA, Boxing, and more.

## Quota Notes

- Listing sports and events: **free** (no quota used)
- Odds and scores: **1 credit** per request
- Historical odds: **10x cost** — Claude will warn you before calling

## Files

```
skills/
  the-odds-api/
    SKILL.md          # Core skill: triggers, patterns, quick reference
    api-reference.md  # Full endpoint docs, all params, response shapes
```

## License

MIT
