# Contributing

This is a personal project. Issues and pull requests are welcome, but there's
no roadmap beyond what the maintainer needs.

## Toolchain

- [bun](https://bun.sh) for the JS-side tooling (commitlint, markdownlint,
  prettier) — nothing here is a JavaScript project, `package.json` just pins
  those tools like everything else.
- [lefthook](https://github.com/evilmartians/lefthook) for git hooks —
  `bun install --frozen-lockfile && bunx lefthook install` after cloning.
- [bats-core](https://github.com/bats-core/bats-core) for the shell script
  tests under `tests/`.
- Docker. [`shellcheck`](https://www.shellcheck.net/) and
  [`actionlint`](https://github.com/rhysd/actionlint) lint the scripts and the
  action/workflow YAML respectively, and `scripts/hook-tool.sh` runs both, in
  CI and in the pre-push hook, from the images `docker/shellcheck` and
  `docker/actionlint` pin. `shellcheck` also runs in pre-commit, over the
  staged scripts only.

## Git hooks

`pre-commit` judges only what the commit contains: each job takes the staged
files, makes no network fetch and reads no other file in the tree. Fixers
(prettier) write only to staged files and restage them.

`pre-push` runs the whole-tree checks, in check mode: `shellcheck`, `actionlint`
(it can't take a file list), bats, prettier, markdownlint, Vale, and the grammar check. CI
runs the same checks. Vale and the grammar check run from container images
too: `scripts/vale.sh` runs the [`alrayyes/vale`](https://github.com/alrayyes/vale)
image, which carries the Google and `proselint` styles, and `scripts/lint-ltex.sh`
runs `ltex-cli-plus`. Each image is pinned once, by tag and digest, in
`docker/<tool>/Dockerfile`, and Dependabot bumps it there.

## Commits

[Conventional Commits](https://www.conventionalcommits.org/), enforced by
commitlint on every commit message. One logical change per commit. Dependabot
can't wrap its commit bodies, so CI lints only the subject of its commits
(`scripts/lint-commits.sh`).

## Pull requests

Every change lands through a pull request against `main`. CI has to be green
before it merges.

The `audit` job fails a pull request only for advisories it adds to `bun.lock`.
What is already on `main` is tracked by `advisory-scan.yml`, which keeps one
open `Dependency advisories` issue and closes it when the audit is clean.
Nothing is ignored.

## Releasing

[release-please](https://github.com/googleapis/release-please) opens a
release pull request from Conventional Commit history; merging it cuts the
release. Nobody picks a version number by hand.
