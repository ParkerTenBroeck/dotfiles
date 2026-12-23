{ pkgs, ...}: {
  imports = [
    ./common.nix
    ../modules/networking/networking.nix
    ../modules/bluetooth.nix
    ../modules/games/steam.nix
    ../modules/games/minecraft.nix
    ../modules/desktop/kde
    ../modules/hardware/thinkpad_tp15_g_3_nvidia.nix
  ];

  nixpkgs.config.allowUnfree = true;

  networking.hostName = "thinkpad";

  networking.firewall.allowedTCPPorts = [ 8000 8080 ];

  home-manager.users.may.home.stateVersion = "26.05";
}
