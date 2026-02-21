# OpenClaw Usability Scale

Use this scale to evaluate whether OpenClaw interactions with `the-odds-api` are predictable, efficient, and safe for quota usage.

## Dimensions

- Setup Friction
- Intent Matching Accuracy
- Response Readability
- Clarification Efficiency
- Quota Safety

## Scoring Rubric (1-5)

### Setup Friction
- 1: Setup frequently fails; required steps are unclear.
- 2: Setup works inconsistently and requires repeated troubleshooting.
- 3: Setup usually works with minor confusion.
- 4: Setup is clear and works in most sessions on first attempt.
- 5: Setup is consistently one-pass with minimal user effort.

### Intent Matching Accuracy
- 1: Common requests map to the wrong endpoint/market.
- 2: Frequent misinterpretation of sport, timeframe, or market.
- 3: Most common intents are handled correctly.
- 4: Correct mapping for nearly all practical requests.
- 5: Correct mapping is consistent across edge and common cases.

### Response Readability
- 1: Output is raw/verbose and hard to act on.
- 2: Important values are present but buried.
- 3: Summary is readable but inconsistently structured.
- 4: Responses are structured, concise, and decision-useful.
- 5: Responses are consistently crisp, scannable, and actionable.

### Clarification Efficiency
- 1: Too many unnecessary follow-up questions.
- 2: Clarifications often delay obvious requests.
- 3: Clarifications are acceptable but not optimized.
- 4: Clarifications are limited to true ambiguity.
- 5: Exactly one concise clarification only when needed.

### Quota Safety
- 1: High-risk calls made without warnings.
- 2: Warnings are inconsistent or late.
- 3: Most quota-impacting calls are communicated.
- 4: Quota impact is consistently stated before expensive calls.
- 5: Quota behavior is explicit, proactive, and reliable.

## Release Gate

Average >= 4.0 and no individual dimension < 3.
