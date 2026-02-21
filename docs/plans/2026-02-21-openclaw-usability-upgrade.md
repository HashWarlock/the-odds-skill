# OpenClaw Usability Upgrade Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Improve this skill's usability for OpenClaw agents by making onboarding faster, response behavior more predictable, and quality measurable with a clear rubric.

**Architecture:** Add a small docs-and-contract layer around the existing `the-odds-api` skill: OpenClaw-focused onboarding in `README.md`, explicit response/clarification guardrails in `SKILL.md`, and a standalone usability scale document. Back these with lightweight shell-based contract tests so behavior requirements are verifiable before release.

**Tech Stack:** Markdown, Bash, `rg`, `git`

---

### Task 1: Add OpenClaw Onboarding Contract for README

**Files:**
- Create: `tests/openclaw/test_readme_onboarding.sh`
- Modify: `README.md`
- Test: `tests/openclaw/test_readme_onboarding.sh`

**Step 1: Write the failing test**

```bash
#!/usr/bin/env bash
set -euo pipefail

file="README.md"

rg -q '^## OpenClaw Quick Start$' "$file" || { echo "Missing OpenClaw Quick Start section"; exit 1; }
rg -q '^## OpenClaw Prompt Patterns$' "$file" || { echo "Missing OpenClaw Prompt Patterns section"; exit 1; }
rg -q '^## OpenClaw Troubleshooting$' "$file" || { echo "Missing OpenClaw Troubleshooting section"; exit 1; }
rg -q 'THE_ODDS_API_KEY' "$file" || { echo "Missing API key guidance"; exit 1; }
```

**Step 2: Run test to verify it fails**

Run: `bash tests/openclaw/test_readme_onboarding.sh`  
Expected: FAIL with "Missing OpenClaw Quick Start section"

**Step 3: Write minimal implementation**

Update `README.md` with three new sections:
- `## OpenClaw Quick Start` with 3-step setup
- `## OpenClaw Prompt Patterns` with 6 example prompts
- `## OpenClaw Troubleshooting` with missing key, unknown sport key, quota warnings

**Step 4: Run test to verify it passes**

Run: `bash tests/openclaw/test_readme_onboarding.sh`  
Expected: PASS (no output, exit 0)

**Step 5: Commit**

```bash
git add README.md tests/openclaw/test_readme_onboarding.sh
git commit -m "docs: add OpenClaw onboarding and prompt pattern guidance"
```

### Task 2: Add OpenClaw Interaction Guardrails to Skill

**Files:**
- Create: `tests/openclaw/test_skill_guardrails.sh`
- Modify: `skills/the-odds-api/SKILL.md`
- Test: `tests/openclaw/test_skill_guardrails.sh`

**Step 1: Write the failing test**

```bash
#!/usr/bin/env bash
set -euo pipefail

file="skills/the-odds-api/SKILL.md"

rg -q '^## OpenClaw Response Contract$' "$file" || { echo "Missing OpenClaw Response Contract"; exit 1; }
rg -q '^## Clarification Policy$' "$file" || { echo "Missing Clarification Policy"; exit 1; }
rg -q 'Do not call /historical/ without explicit user confirmation' "$file" || { echo "Missing historical confirmation rule"; exit 1; }
rg -q 'If THE_ODDS_API_KEY is unset: stop and return setup command' "$file" || { echo "Missing unset key behavior"; exit 1; }
```

**Step 2: Run test to verify it fails**

Run: `bash tests/openclaw/test_skill_guardrails.sh`  
Expected: FAIL with "Missing OpenClaw Response Contract"

**Step 3: Write minimal implementation**

Update `skills/the-odds-api/SKILL.md` to add:
- `## OpenClaw Response Contract` with a fixed answer shape:
  - Intent line
  - Data summary
  - Top 3 actionable lines
  - Quota note when applicable
- `## Clarification Policy` (ask one clarifying question only when sport/market/timeframe is ambiguous)
- Explicit unset-key stop behavior line: "If THE_ODDS_API_KEY is unset: stop and return setup command"
- Explicit historical warning line: "Do not call /historical/ without explicit user confirmation"

**Step 4: Run test to verify it passes**

Run: `bash tests/openclaw/test_skill_guardrails.sh`  
Expected: PASS (no output, exit 0)

**Step 5: Commit**

```bash
git add skills/the-odds-api/SKILL.md tests/openclaw/test_skill_guardrails.sh
git commit -m "docs: add OpenClaw response and clarification guardrails"
```

### Task 3: Create OpenClaw Usability Scale

**Files:**
- Create: `skills/the-odds-api/openclaw-usability-scale.md`
- Create: `tests/openclaw/test_usability_scale.sh`
- Test: `tests/openclaw/test_usability_scale.sh`

**Step 1: Write the failing test**

```bash
#!/usr/bin/env bash
set -euo pipefail

file="skills/the-odds-api/openclaw-usability-scale.md"

test -f "$file" || { echo "Missing usability scale doc"; exit 1; }
rg -q '^# OpenClaw Usability Scale$' "$file" || { echo "Missing document title"; exit 1; }
rg -q '^## Dimensions$' "$file" || { echo "Missing Dimensions section"; exit 1; }
rg -q '^## Scoring Rubric \(1-5\)$' "$file" || { echo "Missing 1-5 rubric section"; exit 1; }
rg -q '^## Release Gate$' "$file" || { echo "Missing Release Gate section"; exit 1; }
```

**Step 2: Run test to verify it fails**

Run: `bash tests/openclaw/test_usability_scale.sh`  
Expected: FAIL with "Missing usability scale doc"

**Step 3: Write minimal implementation**

Create `skills/the-odds-api/openclaw-usability-scale.md` with:
- `## Dimensions`:
  - Setup Friction
  - Intent Matching Accuracy
  - Response Readability
  - Clarification Efficiency
  - Quota Safety
- `## Scoring Rubric (1-5)` with concrete criteria for each dimension
- `## Release Gate`: "Average >= 4.0 and no individual dimension < 3"

**Step 4: Run test to verify it passes**

Run: `bash tests/openclaw/test_usability_scale.sh`  
Expected: PASS (no output, exit 0)

**Step 5: Commit**

```bash
git add skills/the-odds-api/openclaw-usability-scale.md tests/openclaw/test_usability_scale.sh
git commit -m "docs: add OpenClaw usability scale and release gate"
```

### Task 4: Add OpenClaw Quick Reference for Agent Prompts

**Files:**
- Create: `skills/the-odds-api/openclaw-quick-reference.md`
- Create: `tests/openclaw/test_quick_reference.sh`
- Test: `tests/openclaw/test_quick_reference.sh`

**Step 1: Write the failing test**

```bash
#!/usr/bin/env bash
set -euo pipefail

file="skills/the-odds-api/openclaw-quick-reference.md"

test -f "$file" || { echo "Missing quick reference doc"; exit 1; }
rg -q '^# OpenClaw Quick Reference$' "$file" || { echo "Missing title"; exit 1; }
rg -q '^## Prompt Templates$' "$file" || { echo "Missing prompt templates"; exit 1; }
rg -q '^## Sport Key Aliases$' "$file" || { echo "Missing sport aliases"; exit 1; }
rg -q '^## Output Style Examples$' "$file" || { echo "Missing output examples"; exit 1; }
```

**Step 2: Run test to verify it fails**

Run: `bash tests/openclaw/test_quick_reference.sh`  
Expected: FAIL with "Missing quick reference doc"

**Step 3: Write minimal implementation**

Create `skills/the-odds-api/openclaw-quick-reference.md` with:
- 10 prompt templates (odds, scores, events, bookmaker comparison)
- Sport alias map (user phrasing -> canonical sport key)
- Two response examples: concise and detailed

**Step 4: Run test to verify it passes**

Run: `bash tests/openclaw/test_quick_reference.sh`  
Expected: PASS (no output, exit 0)

**Step 5: Commit**

```bash
git add skills/the-odds-api/openclaw-quick-reference.md tests/openclaw/test_quick_reference.sh
git commit -m "docs: add OpenClaw quick reference and prompt templates"
```

### Task 5: Add Unified Verification Script and Final Validation

**Files:**
- Create: `tests/openclaw/run_all.sh`
- Modify: `README.md`
- Test: `tests/openclaw/run_all.sh`

**Step 1: Write the failing test runner**

```bash
#!/usr/bin/env bash
set -euo pipefail

bash tests/openclaw/test_readme_onboarding.sh
bash tests/openclaw/test_skill_guardrails.sh
bash tests/openclaw/test_usability_scale.sh
bash tests/openclaw/test_quick_reference.sh
```

**Step 2: Run the full suite**

Run: `bash tests/openclaw/run_all.sh`  
Expected: PASS (if prior tasks complete) or FAIL with first missing requirement

**Step 3: Write minimal implementation**

Add a short `README.md` section:
- `## OpenClaw Quality Checks`
- One command: `bash tests/openclaw/run_all.sh`

**Step 4: Run final verification**

Run: `bash tests/openclaw/run_all.sh`  
Expected: PASS (exit 0)

Run: `git status --short`  
Expected: only intended docs/tests files changed

**Step 5: Commit**

```bash
git add README.md tests/openclaw/run_all.sh
git commit -m "chore: add OpenClaw usability verification entrypoint"
```

### Task 6: Final Branch Validation and Review Prep

**Files:**
- Modify: `docs/plans/2026-02-21-openclaw-usability-upgrade.md` (checklist status only)
- Test: N/A

**Step 1: Verify full test suite**

Run: `bash tests/openclaw/run_all.sh`  
Expected: PASS

**Step 2: Verify changed files**

Run: `git diff --name-only HEAD~1..HEAD`  
Expected:
- `README.md`
- `skills/the-odds-api/SKILL.md`
- `skills/the-odds-api/openclaw-usability-scale.md`
- `skills/the-odds-api/openclaw-quick-reference.md`
- `tests/openclaw/*`

**Step 3: Request code review**

Run:
```bash
# Use required review workflow from skills:
# superpowers:requesting-code-review
```

**Step 4: Address review feedback**

Run: update files as needed + rerun `bash tests/openclaw/run_all.sh`  
Expected: PASS

**Step 5: Commit review fixes**

```bash
git add -A
git commit -m "chore: apply review feedback for OpenClaw usability upgrade"
```
