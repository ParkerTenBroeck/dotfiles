#!/usr/bin/env bash
nix-channel --add "https://github.com/nix-community/plasma-manager/archive/${1:-trunk}.tar.gz" plasma-manager
