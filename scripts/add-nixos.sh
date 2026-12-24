#!/usr/bin/env bash
nix-channel --add "https://channels.nixos.org/nixos-${1:?Specify a release or unstable}" nixos
