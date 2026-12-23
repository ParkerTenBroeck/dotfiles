{ pkgs, ...}: {
  imports = [
    ./common.nix
    ../modules/desktop/aeroshell.nix
    ../modules/networking/networking.nix
    ../modules/bluetooth.nix
    ../modules/games/minecraft.nix
    ../modules/programs/gui.nix
    ../modules/audio.nix
  ];

  nixpkgs.config.allowUnfree = true;

  networking.hostName = "Windows7";

  home-manager.users.may.home.stateVersion = "26.11";
}
