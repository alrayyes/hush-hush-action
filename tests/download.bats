#!/usr/bin/env bats

setup() {
  source "$BATS_TEST_DIRNAME/../scripts/lib.sh"
  stubs="$(mktemp -d)"
  export ARGS="$stubs/args" CALLS="$stubs/calls" DIRECT_CODE=200 DIRECT_RC=0 API_FAIL="" API_CODE=200 ASSET_CODE=200 RATE_REMAINING="" REDIRECT_REMAINING=""
  : >"$CALLS"
  PATH="$stubs:$PATH"
  # Fake curl: DIRECT_CODE is what github.com/.../download answers, and
  # DIRECT_CODES (space separated) answers one request each before it; the
  # tags endpoint returns a pretty-printed asset list; the asset endpoint
  # returns the file body. API_CODE and ASSET_CODE make an API call fail.
  export DIRECT_CODES="" ASSET_CODES=""
  printf '#!/bin/sh\n' >"$stubs/sleep"
  chmod +x "$stubs/sleep"
  cat >"$stubs/curl" <<'STUB'
#!/bin/bash
ALLARGS="$*"
out="" url="" fmt="" headers=""
while [ $# -gt 0 ]; do
  case "$1" in
  -o) out="$2"; shift ;;
  -w) fmt="$2"; shift ;;
  -D) headers="$2"; shift ;;
  http*) url="$1" ;;
  esac
  shift
done
echo "$url" >>"$CALLS"
echo "$ALLARGS" >>"$ARGS"
case "$url" in
*/releases/download/*)
  seen="$(grep -c '/releases/download/' "$CALLS")"
  read -r -a queue <<<"$DIRECT_CODES"
  code="${queue[$((seen - 1))]:-$DIRECT_CODE}"
  printf '%s' "$code"
  [ "$code" = 200 ] && echo direct >"$out"
  exit "${DIRECT_RC:-0}" ;;
*/releases/tags/*)
  [ -n "$API_FAIL" ] && { printf '000'; exit 7; }
  if [ "$API_CODE" != 200 ]; then
    [ -n "$headers" ] && printf 'HTTP/2 302\r\nX-RateLimit-Remaining: %s\r\nHTTP/2 %s\r\n' "$REDIRECT_REMAINING" "$API_CODE" >"$headers"
    [ -z "$REDIRECT_REMAINING" ] && : >"$headers"
    [ -n "$RATE_REMAINING" ] && printf 'X-RateLimit-Remaining: %s\r\n' "$RATE_REMAINING" >>"$headers"
    printf '%s' "$API_CODE"
    exit 0
  fi
  cat >"$out" <<'JSON'
{
  "id": 1,
  "name": "v1.12.0",
  "assets": [
    {
      "url": "https://api.github.com/repos/o/r/releases/assets/111",
      "id": 111,
      "name": "other.tar.gz",
      "uploader": { "id": 5 }
    },
    {
      "url": "https://api.github.com/repos/o/r/releases/assets/222",
      "id": 222,
      "name": "cli.tar.gz",
      "uploader": { "id": 5 }
    }
  ]
}
JSON
  printf '200'; exit 0 ;;
*/releases/assets/*)
  seen="$(grep -c '/releases/assets/' "$CALLS")"
  read -r -a queue <<<"$ASSET_CODES"
  code="${queue[$((seen - 1))]:-$ASSET_CODE}"
  [ "$code" = 200 ] && echo api >"$out"
  printf '%s' "$code"; exit 0 ;;
esac
exit 1
STUB
  chmod +x "$stubs/curl"
}

teardown() {
  rm -rf "$stubs"
}

@test "a 200 from the download URL is used and the API is never called" {
  run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$status" -eq 0 ]
  [ "$(cat "$stubs/out")" = direct ]
  run grep -q api.github.com "$CALLS"
  [ "$status" -ne 0 ]
}

@test "a 504 from the download URL falls back to the right asset id" {
  DIRECT_CODE=504 run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$status" -eq 0 ]
  [ "$(cat "$stubs/out")" = api ]
  grep -q 'releases/assets/222$' "$CALLS"
  run grep -q 'releases/assets/111' "$CALLS"
  [ "$status" -ne 0 ]
}

@test "a 404 fails at once without trying the API" {
  DIRECT_CODE=404 run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$status" -ne 0 ]
  [[ "$output" == *"not found in release v1.12.0"* ]]
  run grep -q api.github.com "$CALLS"
  [ "$status" -ne 0 ]
}

@test "a 618 followed by a 200 succeeds without calling the API" {
  DIRECT_CODES="618" run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$status" -eq 0 ]
  [ "$(cat "$stubs/out")" = direct ]
  [ "$(grep -c '/releases/download/' "$CALLS")" -eq 2 ]
  run grep -q api.github.com "$CALLS"
  [ "$status" -ne 0 ]
}

@test "a 618 every time is tried three times, then takes the fallback" {
  DIRECT_CODE=618 run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$status" -eq 0 ]
  [ "$(cat "$stubs/out")" = api ]
  [ "$(grep -c '/releases/download/' "$CALLS")" -eq 3 ]
}

@test "a 404 is requested only once" {
  DIRECT_CODE=404 run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$(grep -c . "$CALLS")" -eq 1 ]
}

@test "a rate-limited release API call logs its status and remaining quota" {
  DIRECT_CODE=504 API_CODE=403 RATE_REMAINING=0 run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$status" -ne 0 ]
  [[ "$output" == *"release API call for v1.12.0 failed (HTTP 403, x-ratelimit-remaining 0)"* ]]
}

@test "a failed asset download from the API logs its status" {
  DIRECT_CODE=504 ASSET_CODE=500 run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$status" -ne 0 ]
  [[ "$output" == *"release API download of cli.tar.gz failed (HTTP 500)"* ]]
}

@test "a 618 from the API asset download is tried again" {
  DIRECT_CODE=504 ASSET_CODES="618" run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$status" -eq 0 ]
  [ "$(cat "$stubs/out")" = api ]
  [ "$(grep -c '/releases/assets/' "$CALLS")" -eq 2 ]
}

@test "a 618 stops being retried once the direct try has used its time" {
  sleep() { SECONDS=$((SECONDS + 100)); }
  DIRECT_CODE=618 run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$status" -eq 0 ]
  [ "$(grep -c '/releases/download/' "$CALLS")" -eq 2 ]
}

@test "the remaining quota of an earlier redirect is not reported for the 403" {
  DIRECT_CODE=504 API_CODE=403 REDIRECT_REMAINING=42 run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [[ "$output" == *"(HTTP 403, x-ratelimit-remaining not sent)"* ]]
}

@test "an asset missing from the release API fails with a clear message" {
  DIRECT_CODE=504 run download_release_asset v1.12.0 nope.tar.gz "$stubs/out"
  [ "$status" -ne 0 ]
  [[ "$output" == *"nope.tar.gz is not in the release API listing"* ]]
}

@test "a 200 whose transfer was cut short (curl exit 18) takes the fallback" {
  DIRECT_RC=18 run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$status" -eq 0 ]
  [ "$(cat "$stubs/out")" = api ]
}

@test "no connection at all (code 000, curl exit 7) takes the fallback" {
  DIRECT_CODE=000 DIRECT_RC=7 run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$status" -eq 0 ]
  [ "$(cat "$stubs/out")" = api ]
}

@test "a failing release API call is reported as such" {
  DIRECT_CODE=504 API_FAIL=1 run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$status" -ne 0 ]
  [[ "$output" == *"release API call for v1.12.0 failed"* ]]
}

@test "the retry and timeout flags reach curl" {
  DIRECT_CODE=504 run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  # direct try: short, so a hung github.com can't outlast the job
  head -1 "$ARGS" | grep -q -- '--max-time 20 '
  head -1 "$ARGS" | grep -q -- '--retry 2 '
  # fallback calls: longer leash
  [ "$(tail -n +2 "$ARGS" | grep -c -- '--retry 2 .*--max-time 30 ')" -eq 2 ]
  run grep -q -- '--max-time 120' "$ARGS"
  [ "$status" -ne 0 ]
}

@test "no Authorization header is ever sent, even with GITHUB_TOKEN set" {
  DIRECT_CODE=504 GITHUB_TOKEN=tok run download_release_asset v1.12.0 cli.tar.gz "$stubs/out"
  [ "$status" -eq 0 ]
  run grep -qi 'authorization' "$ARGS"
  [ "$status" -ne 0 ]
}

@test "install.sh stops on a too-old cli-version before downloading anything" {
  HHC_VERSION=v1.10.2 run "$BATS_TEST_DIRNAME/../scripts/install.sh"
  [ "$status" -eq 1 ]
  [[ "$output" == *"v1.10.2 is too old"* ]]
  [ ! -s "$CALLS" ]
}
