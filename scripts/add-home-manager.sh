#!/usr/bin/env bash
release=${1:?Specify a release or unstable}
ref="release-$release"
[[ $release == unstable ]] && ref=master
nix-channel --add "https://github.com/nix-community/home-manager/archive/$ref.tar.gz" home-manager
