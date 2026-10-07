#!/usr/bin/env bash
# Execute the manifest's selected checks with content-keyed result reuse.
set -euo pipefail
: "${CCID_BIN:?Missing verified ccid job runtime}"
: "${CI_COMMIT_SHA:?Missing verified source revision}"
: "${CI_REPOSITORY_URL:?Missing canonical repository identity}"
: "${CHECKS:?Missing declared check selection}"
if [ "$CHECKS" != "syntax,install" ]; then
  echo "CHECKS must be exactly 'syntax,install', got: $CHECKS" >&2
  exit 2
fi
cache_root=${CI_CACHE_ROOT:-${CARGO_HOME:-}}
[[ $cache_root = /* ]] || { echo 'An absolute persistent CI_CACHE_ROOT or CARGO_HOME is required' >&2; exit 2; }
namespace=$(printf '%s' "$CI_REPOSITORY_URL" | sha256sum | cut -c1-24)
state="$cache_root/ccid-cached/$namespace"
toolchains=${CI_TOOLCHAIN_ROOT:-$cache_root/ccid-cached/toolchains}
[[ $toolchains = /* ]] || { echo 'CI_TOOLCHAIN_ROOT must be absolute' >&2; exit 2; }
mkdir -p "$state" "$toolchains"
exec 9>"$state/lock"
flock -w "${CI_TIMEOUT:-2700}" 9
mkdir -p "$state/moon-cache/hashes" "$state/moon-cache/outputs" "$state/moon-home"
mkdir -p .moon/cache
# Tool installation is an explicit part of this job, in persistent CI storage.
tool_source=github:NixOS/nixpkgs/b7c2ada94fe99c15b0dbcf4d11fd7850b957a436
tool_paths=$(nix build --no-link --print-out-paths "$tool_source#moon" "$tool_source#proto" "$tool_source#ruby")
for path in $tool_paths; do PATH="$path/bin:$PATH"; done
# Scoped Linuxbrew bootstrap: immutable Homebrew/brew commit (7.0.8,
# a57af195cf9d7addb48bdb1204c9151313cd0057, tag resolved via releases API),
# cloned job-locally under persistent $state — no host /home/linuxbrew prefix,
# no sudo. The checkout layout makes the job-local dir the brew prefix.
# First run also vendors portable ruby and taps homebrew/core (the formula's
# git dependency); HOMEBREW_NO_AUTO_UPDATE keeps the pin exact afterwards.
command -v git >/dev/null || { echo "git is required for the linuxbrew bootstrap" >&2; exit 2; }
BREW_COMMIT=a57af195cf9d7addb48bdb1204c9151313cd0057
BREW_HOME="$state/linuxbrew"
if [ ! -x "$BREW_HOME/Homebrew/bin/brew" ]; then
  rm -rf "$BREW_HOME"
  mkdir -p "$BREW_HOME"
  git init -q "$BREW_HOME/Homebrew"
  git -C "$BREW_HOME/Homebrew" remote add origin https://github.com/Homebrew/brew.git
  git -C "$BREW_HOME/Homebrew" fetch --depth 1 origin "$BREW_COMMIT"
  git -C "$BREW_HOME/Homebrew" checkout -q FETCH_HEAD
fi
test "$(git -C "$BREW_HOME/Homebrew" rev-parse HEAD)" = "$BREW_COMMIT" || { echo "linuxbrew checkout drifted" >&2; exit 2; }
export PATH="$BREW_HOME/Homebrew/bin:$PATH"
# Installed formula binaries link into the scoped prefix bin (not Homebrew/bin):
# put it on PATH so the `dotkeeper version` gate exercises the just-installed
# binary from this HEAD, never a stray system copy.
mkdir -p "$BREW_HOME/bin"
export PATH="$BREW_HOME/bin:$PATH"
export HOMEBREW_NO_AUTO_UPDATE=1
# Homebrew looks for /usr/bin/curl and /usr/bin/git, which the Crow agent pod does not have; point it at
# the ones the job already resolved (the same executables the rest of this script uses).
export HOMEBREW_CURL_PATH="$(command -v curl)" HOMEBREW_GIT_PATH="$(command -v git)"
brew tap | grep -qx "homebrew/core" || brew tap homebrew/core
export PROTO_HOME="$toolchains/proto" RUSTUP_HOME="$toolchains/rustup"
shared_cargo_home=${CARGO_HOME:-}
export CARGO_HOME="$toolchains/cargo" MOON_HOME="$state/moon-home"
export PROTO_AUTO_CLEAN=false PROTO_TELEMETRY=false PROTO_YES=true
export RUSTUP_INIT_SKIP_PATH_CHECK=yes RUSTUP_TOOLCHAIN=stable
export PATH="$(dirname "$CCID_BIN"):$CARGO_HOME/bin:$PROTO_HOME/shims:$PROTO_HOME/bin:$PATH"
export CI_JOBS="${CI_JOBS:-2}"
export CARGO_NET_GIT_FETCH_WITH_CLI=true
# Append to any git config the verified runtime already supplies through the environment.
git_config_base=${GIT_CONFIG_COUNT:-0}
export GIT_CONFIG_COUNT=$((git_config_base + 2))
export "GIT_CONFIG_KEY_$((git_config_base + 0))=url.https://git.corbet.ch/corbet-libs/.insteadOf"
export "GIT_CONFIG_VALUE_$((git_config_base + 0))=https://github.com/corbet-libs/"
export "GIT_CONFIG_KEY_$((git_config_base + 1))=url.https://git.corbet.ch/corbet-foss/.insteadOf"
export "GIT_CONFIG_VALUE_$((git_config_base + 1))=https://github.com/corbet-foss/"
# Shared-first toolchain lock: jobs share a provisioned toolchain and take
# exclusive only to provision missing pieces. Same lock file, so old
# whole-job-exclusive runners interoperate (they just serialize).
TOOLCHAIN_LOCK_FILE="$toolchains/install.lock"
TOOLCHAIN_LOCK_TIMEOUT="${CI_TIMEOUT:-2700}"
TOOLCHAIN_WANT_NIGHTLY=0
TOOLCHAIN_WASM_TARGETS=
# shellcheck source=toolchain-lock.sh
source "$(dirname "${BASH_SOURCE[0]}")/toolchain-lock.sh"
toolchain_ensure
export CCID_SOURCE_REVISION="$CI_COMMIT_SHA"
"$CCID_BIN" render --repo "$PWD" --check
proto --version
moon --version
ruby --version
brew --version
"$CCID_BIN" cached --repo "$PWD" --check syntax
test -s ".ccid/results/syntax.jsonl"
# Install gate stays fresh: it installs live release bottles, so it runs via
# `ccid check`, never restored from cache.
"$CCID_BIN" check --repo "$PWD" --check install
