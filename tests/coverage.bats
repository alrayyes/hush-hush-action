#!/usr/bin/env bats
# tests/coverage.sh against a stand-in for docker, which writes the report the
# real container would.

setup() {
  repo="$(mktemp -d)"
  mkdir -p "$repo/tests" "$repo/bin"
  cp "$BATS_TEST_DIRNAME/coverage.sh" "$repo/tests/"
  cat >"$repo/bin/docker" <<'STUB'
#!/usr/bin/env bash
mkdir -p "$STUB_REPO/coverage-out/bats.1"
printf '{\n  "covered_lines": %s,\n  "total_lines": %s,\n}\n' "$STUB_LINES" "$STUB_LINES" \
  >"$STUB_REPO/coverage-out/bats.1/coverage.json"
STUB
  chmod +x "$repo/bin/docker"
}

teardown() {
  rm -rf "$repo"
}

@test "coverage.sh fails on a report with no lines" {
  run env PATH="$repo/bin:$PATH" STUB_REPO="$repo" STUB_LINES=0 "$repo/tests/coverage.sh"
  [ "$status" -ne 0 ]
  [[ "$output" == *"no lines"* ]]
}

@test "coverage.sh passes on a report with lines" {
  run env PATH="$repo/bin:$PATH" STUB_REPO="$repo" STUB_LINES=81 "$repo/tests/coverage.sh"
  [ "$status" -eq 0 ]
}
