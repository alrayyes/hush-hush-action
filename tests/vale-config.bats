#!/usr/bin/env bats

# `vale sync` fetches the latest release of a bare package name, so an upstream
# rule change can fail CI on an unchanged tree.
@test "every Vale package is pinned to a versioned release URL" {
  # Exactly one line: Vale reads a later `Packages` over an earlier one.
  mapfile -t lines < <(grep -E '^[[:space:]]*Packages[[:space:]]*=' "$BATS_TEST_DIRNAME/../.vale.ini")
  echo "Packages lines: ${#lines[@]}"
  [ "${#lines[@]}" -eq 1 ]

  IFS=',' read -ra packages <<<"${lines[0]#*=}"
  [ "${#packages[@]}" -gt 0 ]
  for package in "${packages[@]}"; do
    package=${package//[[:space:]]/}
    echo "package: $package"
    [[ "$package" =~ ^https://.+/releases/download/v[0-9]+\.[0-9]+\.[0-9]+/[A-Za-z-]+\.zip$ ]]
  done
}
