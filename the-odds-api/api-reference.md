# The Odds API v4 — Full Reference

Base URL: `https://api.the-odds-api.com/v4`
Auth: `?apiKey=$THE_ODDS_API_KEY` on every request

## Response Headers (Quota Tracking)

Every response includes:
- `x-requests-remaining` — quota credits left
- `x-requests-used` — credits used this period
- `x-requests-last` — cost of the last request

---

## Endpoints

### 1. GET /sports
List all available sports and leagues.

**Quota cost:** Free (no credits used)

**Parameters:**

| Param | Required | Values | Default |
|---|---|---|---|
| `apiKey` | Yes | your key | — |
| `all` | No | `true`/`false` | `false` (active only) |

**Example:**
```bash
curl -s "https://api.the-odds-api.com/v4/sports?apiKey=$THE_ODDS_API_KEY" \
  | jq '.[] | select(.active==true) | {key, title, description}'
```

**Response shape:**
```json
[
  {
    "key": "americanfootball_nfl",
    "group": "American Football",
    "title": "NFL",
    "description": "US Football",
    "active": true,
    "has_outrights": false
  }
]
```

---

### 2. GET /sports/{sport}/odds
Current odds from bookmakers for a sport.

**Quota cost:** 1 credit per region requested

**Parameters:**

| Param | Required | Values | Default |
|---|---|---|---|
| `apiKey` | Yes | your key | — |
| `regions` | Yes | `us`, `uk`, `eu`, `au` (comma-separated) | — |
| `markets` | No | `h2h`, `spreads`, `totals`, `outrights` | `h2h` |
| `oddsFormat` | No | `american`, `decimal`, `fractional` | `decimal` |
| `dateFormat` | No | `iso`, `unix` | `iso` |
| `eventIds` | No | comma-separated event IDs | all events |
| `bookmakers` | No | comma-separated bookmaker keys | all |
| `commenceTimeFrom` | No | ISO 8601 timestamp | — |
| `commenceTimeTo` | No | ISO 8601 timestamp | — |

**Example:**
```bash
curl -s "https://api.the-odds-api.com/v4/sports/americanfootball_nfl/odds?apiKey=$THE_ODDS_API_KEY&regions=us&markets=h2h,spreads&oddsFormat=american" \
  | jq '.[] | {
      game: "\(.home_team) vs \(.away_team)",
      time: .commence_time,
      books: [.bookmakers[] | {
        bk: .key,
        markets: [.markets[] | {
          type: .key,
          outcomes: [.outcomes[] | {team: .name, price: .price, point: .point}]
        }]
      }]
    }'
```

**Response shape:**
```json
[
  {
    "id": "abc123",
    "sport_key": "americanfootball_nfl",
    "sport_title": "NFL",
    "commence_time": "2026-01-18T20:00:00Z",
    "home_team": "Kansas City Chiefs",
    "away_team": "Buffalo Bills",
    "bookmakers": [
      {
        "key": "draftkings",
        "title": "DraftKings",
        "last_update": "2026-01-18T18:00:00Z",
        "markets": [
          {
            "key": "h2h",
            "last_update": "2026-01-18T18:00:00Z",
            "outcomes": [
              {"name": "Kansas City Chiefs", "price": -150},
              {"name": "Buffalo Bills", "price": 130}
            ]
          },
          {
            "key": "spreads",
            "outcomes": [
              {"name": "Kansas City Chiefs", "price": -110, "point": -3.5},
              {"name": "Buffalo Bills", "price": -110, "point": 3.5}
            ]
          }
        ]
      }
    ]
  }
]
```

**Market types:**
- `h2h` — Moneyline / match winner (includes Draw outcome for soccer)
- `spreads` — Point spread / Asian handicap
- `totals` — Over/Under
- `outrights` — Futures / outright winner

---

### 3. GET /sports/{sport}/scores
Live and recent game scores.

**Quota cost:** 1 credit per request

**Parameters:**

| Param | Required | Values | Default |
|---|---|---|---|
| `apiKey` | Yes | your key | — |
| `daysFrom` | No | `1`–`3` | 1 (past 24h) |
| `dateFormat` | No | `iso`, `unix` | `iso` |
| `eventIds` | No | comma-separated event IDs | all |

**Example:**
```bash
curl -s "https://api.the-odds-api.com/v4/sports/basketball_nba/scores?apiKey=$THE_ODDS_API_KEY&daysFrom=1" \
  | jq '.[] | {
      game: "\(.home_team) vs \(.away_team)",
      time: .commence_time,
      completed: .completed,
      scores: (.scores // "in progress" | if type == "array" then [.[] | "\(.name): \(.score)"] else . end)
    }'
```

**Response shape:**
```json
[
  {
    "id": "abc123",
    "sport_key": "basketball_nba",
    "commence_time": "2026-01-18T00:00:00Z",
    "completed": true,
    "home_team": "Los Angeles Lakers",
    "away_team": "Boston Celtics",
    "scores": [
      {"name": "Los Angeles Lakers", "score": "112"},
      {"name": "Boston Celtics", "score": "108"}
    ],
    "last_update": "2026-01-18T03:30:00Z"
  }
]
```

---

### 4. GET /sports/{sport}/events
Upcoming and live events (no odds data).

**Quota cost:** Free (no credits used)

**Parameters:**

| Param | Required | Values | Default |
|---|---|---|---|
| `apiKey` | Yes | your key | — |
| `dateFormat` | No | `iso`, `unix` | `iso` |
| `eventIds` | No | comma-separated IDs | all |
| `commenceTimeFrom` | No | ISO 8601 timestamp | — |
| `commenceTimeTo` | No | ISO 8601 timestamp | — |

**Example:**
```bash
curl -s "https://api.the-odds-api.com/v4/sports/soccer_epl/events?apiKey=$THE_ODDS_API_KEY" \
  | jq '.[] | {id: .id, game: "\(.home_team) vs \(.away_team)", time: .commence_time}'
```

---

### 5. GET /sports/{sport}/events/{eventId}/odds
Odds for a single event, supports more market types.

**Quota cost:** 1 credit per region

**Parameters:** Same as `/sports/{sport}/odds` plus:

| Param | Required | Values |
|---|---|---|
| `markets` | No | All market types including `alternate_spreads`, `alternate_totals`, `btts`, `draw_no_bet` |

**Example:**
```bash
EVENT_ID="abc123"
curl -s "https://api.the-odds-api.com/v4/sports/soccer_epl/events/$EVENT_ID/odds?apiKey=$THE_ODDS_API_KEY&regions=uk&markets=h2h,btts&oddsFormat=decimal"
```

---

### 6. GET /sports/{sport}/participants
Teams or players for a sport.

**Quota cost:** Free

**Example:**
```bash
curl -s "https://api.the-odds-api.com/v4/sports/americanfootball_nfl/participants?apiKey=$THE_ODDS_API_KEY" \
  | jq '.[] | .name'
```

---

### 7. GET /historical/sports/{sport}/odds
Past odds snapshot at a specific point in time.

**⚠️ Quota cost: 10x multiplier** — warn user before calling.

**Parameters:**

| Param | Required | Values |
|---|---|---|
| `apiKey` | Yes | your key |
| `regions` | Yes | `us`, `uk`, `eu`, `au` |
| `markets` | No | `h2h`, `spreads`, `totals` |
| `date` | Yes | ISO 8601 timestamp (e.g., `2026-01-18T12:00:00Z`) |
| `oddsFormat` | No | `american`, `decimal` |

**Example:**
```bash
curl -s "https://api.the-odds-api.com/v4/historical/sports/americanfootball_nfl/odds?apiKey=$THE_ODDS_API_KEY&regions=us&markets=h2h&date=2026-01-18T12:00:00Z"
```

---

### 8. GET /historical/sports/{sport}/events
Historical event list at a point in time.

**Quota cost:** Free (but confirm — historical endpoints vary)

**Parameters:** Same as `/sports/{sport}/events` plus `date` (required, ISO 8601).

---

### 9. GET /sports/{sport}/events/{eventId}/markets
Available markets and bookmakers for a single event.

**Quota cost:** Free

**Example:**
```bash
curl -s "https://api.the-odds-api.com/v4/sports/soccer_epl/events/$EVENT_ID/markets?apiKey=$THE_ODDS_API_KEY" \
  | jq '.'
```

---

## Common Bookmaker Keys

| Key | Name |
|---|---|
| `draftkings` | DraftKings |
| `fanduel` | FanDuel |
| `betmgm` | BetMGM |
| `caesars` | Caesars |
| `pointsbetus` | PointsBet |
| `bet365` | Bet365 (UK/AU) |
| `williamhill_us` | William Hill US |
| `bovada` | Bovada |
| `betrivers` | BetRivers |
| `unibet_us` | Unibet |

---

## Complete Sport Keys Reference

### American Football
- `americanfootball_nfl` — NFL
- `americanfootball_ncaaf` — College Football

### Basketball
- `basketball_nba` — NBA
- `basketball_ncaab` — College Basketball

### Baseball
- `baseball_mlb` — MLB

### Ice Hockey
- `icehockey_nhl` — NHL

### Soccer
- `soccer_epl` — English Premier League
- `soccer_uefa_champs_league` — UEFA Champions League
- `soccer_usa_mls` — MLS
- `soccer_spain_la_liga` — La Liga
- `soccer_germany_bundesliga` — Bundesliga
- `soccer_italy_serie_a` — Serie A
- `soccer_france_ligue_one` — Ligue 1

### Other
- `tennis_atp_french_open` — ATP Tennis
- `golf_pga_championship` — PGA Golf
- `mma_mixed_martial_arts` — UFC/MMA
- `boxing_boxing` — Boxing

*Always call `/v4/sports` to get the authoritative list — keys change with seasons.*
