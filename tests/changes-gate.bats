#!/usr/bin/env bats

# `audit` is a required check and `changes` isn't. GitHub counts a skipped job
# as a pass, so `audit` has to run, and fail, whenever `changes` didn't succeed.

# One job's block from ci.yml.
job() {
  awk -v name="  $1:" '$0 == name { on = 1; print; next }
    on && /^  [^ #]/ { exit }
    on' "$BATS_TEST_DIRNAME/../.github/workflows/ci.yml"
}

@test "audit runs whenever changes didn't succeed, a cancelled one included" {
  run job audit
  [[ "$output" == *"if: always() && (needs.changes.result != 'success' || needs.changes.outputs.deps == 'true')"* ]]
}

@test "audit fails in its first step when changes didn't succeed" {
  first=$(job audit | awk '/^    steps:$/ { on = 1; next }
    on && /^      - / { n++ }
    n == 1')
  echo "$first"
  [[ "$first" == *"if: needs.changes.result != 'success'"* ]]
  [[ "$first" == *"exit 1"* ]]
}
