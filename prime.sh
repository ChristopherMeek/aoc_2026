#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

if [[ "$(uname -s)" != Linux ]]; then
  echo "prime.sh requires Linux." >&2
  exit 1
fi

packages=()
command -v gleam >/dev/null 2>&1 || packages+=(gleam)
command -v erl >/dev/null 2>&1 || packages+=(erlang)
command -v rebar3 >/dev/null 2>&1 || packages+=(rebar3)

if (( ${#packages[@]} > 0 )); then
  if ! command -v pacman >/dev/null 2>&1; then
    echo "Install the missing tools (${packages[*]}) using your Linux package manager, then rerun prime.sh." >&2
    echo "Automatic tool installation is supported on CachyOS/Arch Linux (pacman)." >&2
    exit 1
  fi

  if (( EUID == 0 )); then
    pacman -S --needed "${packages[@]}"
  else
    sudo pacman -S --needed "${packages[@]}"
  fi
fi

gleam --version
gleam deps download
gleam build
echo "Ready! Run gleam test or gleam run -- 1."
