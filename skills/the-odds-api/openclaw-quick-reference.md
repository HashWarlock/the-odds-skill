# OpenClaw Quick Reference

Use these templates to drive consistent requests and outputs when querying `the-odds-api`.

## Prompt Templates

1. Show me current NFL moneyline odds (US region, american format).
2. List tonight's NBA spreads from major US bookmakers.
3. Get EPL match odds this weekend in decimal format.
4. Compare totals for Lakers vs Celtics across top books.
5. Show live MLB scores from the last 24 hours.
6. List upcoming NHL events and start times.
7. What sports keys are active right now?
8. Show UFC odds for the next scheduled event.
9. Give me MLS h2h odds and best available price.
10. Compare Chiefs game odds across DraftKings, FanDuel, and BetMGM.

## Sport Key Aliases

- "NFL" -> `americanfootball_nfl`
- "College football" -> `americanfootball_ncaaf`
- "NBA" -> `basketball_nba`
- "MLB" -> `baseball_mlb`
- "NHL" -> `icehockey_nhl`
- "Premier League" -> `soccer_epl`
- "Champions League" -> `soccer_uefa_champs_league`
- "MLS" -> `soccer_usa_mls`
- "ATP tennis" -> `tennis_atp_french_open`

## Output Style Examples

### Concise Style

Intent: NBA moneyline odds tonight (US, american)  
Summary: 7 games found, 11 bookmakers with h2h prices  
Top 3:
- Celtics -145 vs Knicks +125 (Book A)
- Lakers +110 vs Suns -130 (Book B)
- Bucks -160 vs Heat +140 (Book C)

### Detailed Style

Intent: EPL weekend odds (decimal, UK)  
Summary: 10 events, 9 books, `h2h` market  
Actionable:
- Arsenal vs Spurs: Arsenal 1.80 / Draw 3.60 / Spurs 4.40
- Liverpool vs Chelsea: Liverpool 2.05 / Draw 3.45 / Chelsea 3.50
- City vs United: City 1.65 / Draw 4.10 / United 5.00
Quota note: Odds endpoint used; request cost depends on region count.
