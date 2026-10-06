#!/usr/bin/env bash
# Linux install gate (CI `Formula` job, ubuntu leg, verbatim steps).
# `brew` comes from the job-local Linuxbrew bootstrap in .ci/run-cached.sh
# (immutable pin, no host prefix/sudo); the guard below stays as fail-closed
# fallback. Fresh-only: installs real bottles from the live network, so it
# runs via `ccid check`, never cached.
# The macOS matrix leg needs a mac runner: exact native platform contract,
# documented in the .ci/ccid.toml header, not ported.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
if ! command -v brew >/dev/null 2>&1; then
  echo "brew is required on PATH (job-local Linuxbrew bootstrap in .ci/run-cached.sh)." >&2
  exit 2
fi
tap_dir="$(brew --repository)/Library/Taps/corbet-labs/homebrew-dotkeeper"
mkdir -p "$(dirname "$tap_dir")"
# The Linuxbrew prefix persists across jobs, but the workspace checkout does
# not: a tap symlink left by a previous run may point at a stale tree and
# would then test the wrong HEAD. Verify the target matches this checkout;
# replace our own stale symlink, fail closed on anything else.
if [ -L "$tap_dir" ]; then
  link_target="$(readlink "$tap_dir")"
  if [ "$link_target" != "$PWD" ]; then
    echo "tap symlink points at stale workspace ($link_target); relinking to $PWD" >&2
    rm "$tap_dir"
    ln -s "$PWD" "$tap_dir"
  fi
elif [ -e "$tap_dir" ]; then
  echo "tap path exists and is not our symlink: $tap_dir" >&2
  exit 2
else
  ln -s "$PWD" "$tap_dir"
fi
brew tap
test -f "$tap_dir/Formula/dotkeeper.rb"
brew install --formula corbet-labs/dotkeeper/dotkeeper
dotkeeper version
formula_version=$(sed -n 's/^  version "\(.*\)"/\1/p' Formula/dotkeeper.rb)
dotkeeper version | grep -qw "$formula_version" || {
  echo "formula says $formula_version, binary says $(dotkeeper version)" >&2
  exit 1
}
brew test corbet-labs/dotkeeper/dotkeeper
brew list dotkeeper
