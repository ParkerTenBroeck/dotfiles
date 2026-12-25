{ lib, ... }: {
  imports = [
    ./common.nix
    ../modules/networking/networking.nix
    ../modules/networking/wireguard-server.nix
    ../modules/services/forgejo.nix
    ../modules/services/revprox.nix
  ];

  nixpkgs.config.allowUnfree = false;

  networking.hostName = "server";
  networking.firewall.allowedTCPPorts = [ 80 443 ];

  system.stateVersion = "25.11";
  home-manager.users.may.home.stateVersion = "26.11";
}
