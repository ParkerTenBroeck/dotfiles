#!/usr/bin/env bash

host=${1%.nix}

nix-instantiate --extra-experimental-features 'nix-command flakes' \
  --eval --strict '<nixpkgs/nixos>' \
  -A config.system.build.toplevel.drvPath \
  --arg configuration \
  "import ./test/eval-shim.nix { host = ./hosts/$host.nix; }" \
  >/dev/null
