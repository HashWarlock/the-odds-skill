#!/usr/bin/env bash
set -euo pipefail

bash tests/openclaw/test_readme_onboarding.sh
bash tests/openclaw/test_skill_guardrails.sh
bash tests/openclaw/test_usability_scale.sh
bash tests/openclaw/test_quick_reference.sh
