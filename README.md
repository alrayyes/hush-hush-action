# Hush Hush Action

[![CI](https://github.com/alrayyes/hush-hush-action/actions/workflows/ci.yml/badge.svg)](https://github.com/alrayyes/hush-hush-action/actions)
[![Codecov](https://codecov.io/gh/alrayyes/hush-hush-action/graph/badge.svg)](https://codecov.io/gh/alrayyes/hush-hush-action)
[![licence](https://img.shields.io/badge/licence-GPL--3.0-blue)](LICENSE)

A composite GitHub/Forgejo Actions action that fetches and decrypts one
secret from a self-hosted [Hush Hush](https://github.com/alrayyes/Hush-Hush)
secrets object store, masking both the age identity and the fetched value
before either can reach a log.

## Requirements

- A running [hush-hush](https://github.com/alrayyes/Hush-Hush) server,
  reachable from the runner. Fetching an object requires a credential - a
  consumer read token, scoped to whichever consumer it's bound to (see
  below).
- `bash` and `curl` on the runner image, installed before this action runs.
  Minimal images such as Alpine ship neither, so install them first, for
  example `apk add --no-cache bash curl`. The action's first step checks and
  fails with that hint instead of a bare exit 127.
- An age keypair whose private key can decrypt the object you're fetching
  (`age-keygen`) - store the private key as a repo (or org) secret, never a
  literal in the workflow file. The `identity` input is only the
  `AGE-SECRET-KEY-...` line, not the whole `age-keygen` output: the comment
  lines around it make the key fail to parse and leak into the log.
  A post-quantum hybrid key (`age-keygen -pq`, whose private key line starts
  `AGE-SECRET-KEY-PQ-1`) works the same way, but only with a `hush-hush-cli` that reads hybrid
  keys: set `cli-version` to the first release after
  [hush-hush-cli#386](https://github.com/alrayyes/hush-hush-cli/issues/386),
  or the fetch fails with an age parse error.
- A consumer read token for the object you're fetching, issued from
  hush-hush's own settings page - store it as a repo (or org) secret the
  same way as the identity.
- The runner is Linux or macOS, amd64 or arm64 - `hush-hush-cli` ships no
  Windows release this action installs.
- The exact `hush-hush-cli` release tag you want installed (`cli-version`) -
  v1.11.0 or newer, because the action always passes `--consumer-token`. An
  older tag fails during installation with a message saying so. See
  [its releases](https://github.com/alrayyes/hush-hush-cli/releases).

## Usage

```yaml
- uses: alrayyes/hush-hush-action@v1
  id: hh
  with:
    server: https://hush-hush.example.internal
    identity: ${{ secrets.HUSH_HUSH_IDENTITY }}
    object-id: prod_deploy_webhook
    consumer-token: ${{ secrets.HUSH_HUSH_CONSUMER_TOKEN }}
    cli-version: v1.11.0

- run: curl -X POST "$WEBHOOK"
  env:
    WEBHOOK: ${{ steps.hh.outputs.value }}
```

On Forgejo, reference it by full URL instead:

```yaml
- uses: https://github.com/alrayyes/hush-hush-action@v1
```

### Inputs

| Input            | Required | Description                                                                                                                                                                                                  |
| ---------------- | -------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `server`         | yes      | Base URL of the hush-hush server.                                                                                                                                                                            |
| `identity`       | yes      | Age private key that can decrypt the object. Pass it from a repo secret, never a literal.                                                                                                                    |
| `object-id`      | yes      | The hush-hush object id to fetch.                                                                                                                                                                            |
| `caller`         | no       | Self-reported `X-Caller` label recorded in hush-hush's audit log. Defaults to `<repository>/<workflow>`.                                                                                                     |
| `consumer-token` | no       | Read-only, consumer-scoped bearer token. hush-hush rejects the fetch without one - pass it from a repo secret.                                                                                               |
| `fetch-attempts` | no       | Tries before a failure ends the step. A timeout, a connection error or an HTTP 5xx answer from the server is retried. Default `3`, waiting 2 then 4 seconds. A 401, 403, 404 or any other 4xx never retries. |
| `cli-version`    | yes      | Exact `hush-hush-cli` release tag to install, for example `v1.11.0`.                                                                                                                                         |

### Outputs

| Output  | Description                          |
| ------- | ------------------------------------ |
| `value` | The decrypted secret value (masked). |

## How the masking works, and its limit

The `identity` input, a non-empty `consumer-token` input, and the fetched
plaintext are all registered with `::add-mask::` the moment they're
available, before any can appear in a log line - Forgejo and GitHub only
auto-mask their own `secrets.*` context, not a value fetched from outside
it at runtime, so this action does that registration itself.

**That masking is scoped to values already seen when a log line is
written.** If a later step or job echoes `steps.hh.outputs.value` (or
anything derived from it) without that value having already been through
`::add-mask::` in _that_ step's own process, it won't be masked there.
Consume the output in the same step right after fetching it, or
`::add-mask::` it again yourself before logging anything derived from it
further downstream.

The action never writes the decrypted value to disk.

## Development

See [CONTRIBUTING.md](CONTRIBUTING.md).

- `bats tests/*.bats` - fast unit tests for the scripts in `scripts/` (OS/arch
  mapping, checksum verification, masked-output formatting and the like), and
  checks that `tests/coverage.sh` fails on an empty report. No network, no Docker.
- `tests/integration/run.sh` - a real end-to-end test: a real hush-hush
  server, a real Forgejo instance, and a real Forgejo Actions runner, all in
  Docker. Pushes a fixture repo that uses this action via `uses: ./` and
  asserts the run actually succeeds with the right value. Needs `docker`,
  `curl`, `jq`, `age-keygen`, and `git`, plus `zstd` to print the fixture
  job's step logs when it fails. This is also what exercises
  `scripts/install.sh` and `scripts/get.sh` - the coverage below doesn't
  measure them.
- `tests/coverage.sh` - line coverage for `scripts/lib.sh` via `kcov`, over
  `tests/lib.bats` and `tests/download.bats`, uploaded to [Codecov](https://codecov.io/gh/alrayyes/hush-hush-action).
  Needs `docker`: it runs inside a `ubuntu:22.04` container (kcov isn't
  packaged for 24.04), measures as your user, and fails on an empty report.
- CI also uploads `tests/*.bats`'s JUnit output to Codecov Test Analytics,
  so a red PR shows which test failed and its history, not just a coverage
  delta.

## Reports

CI publishes its results on every push to `main`:

- [Reports index](https://apis.ryankes.eu/hush-hush-action/reports/)
- [Unit test results](https://apis.ryankes.eu/hush-hush-action/reports/tests/unit.xml) (JUnit XML)
- [Coverage](https://apis.ryankes.eu/hush-hush-action/reports/coverage/) (kcov HTML)
- [Coverage](https://apis.ryankes.eu/hush-hush-action/reports/coverage/coverage.xml) (Cobertura XML)

## Licence

[GPL-3.0](LICENSE), same as
[Hush Hush](https://github.com/alrayyes/Hush-Hush) and
[hush-hush-cli](https://github.com/alrayyes/hush-hush-cli).
