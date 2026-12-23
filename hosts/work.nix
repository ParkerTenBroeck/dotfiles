{ pkgs, lib, config, ... }: {
  imports = [
    ./common.nix
    ../modules/networking/networking.nix
    ../modules/bluetooth.nix
    ../modules/fonts.nix
    ../modules/programs/packages.nix
    # ../modules/programs/tex.nix
    ../modules/services/docker.nix
    ../modules/desktop/kde
    ../modules/hardware/thinkpad_tp15_g_3_nvidia.nix
  ];


   networking.extraHosts = ''
      127.0.0.1 wt.com www.wt.com wt.com
      ::1 wt.com www.wt.com wt.com    
  '';

  nixpkgs.config.allowUnfree = true;

  virtualisation.docker.enable = true;
  users.users.may.extraGroups = [ "docker" ];

  networking.hostName = "work";
  networking.firewall.allowedTCPPorts = [ 5900 8026 25565 42069 8000 8080 9003 ];

  programs.nix-ld.enable = true;

  home-manager.users.may.programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings.wt = {
      HostName = "host.westminsterteak.com";
      User = "adminster";
      Port = 22448;
      SetEnv.TERM = "xterm-256color";
      IdentityFile = "~/.ssh/wt_rsa";
    };

    settings.wt_root = {
      HostName = "host.westminsterteak.com";
      User = "root";
      Port = 22448;
      SetEnv.TERM = "xterm-256color";
      IdentityFile = "~/.ssh/wt_rsa";
    };

    settings.host_wt = {
      HostName = "hostv2.westminsterteak.com";
      User = "admin";
      Port = 22448;
      SetEnv.TERM = "xterm-256color";
      IdentityFile = "~/.ssh/wt_ed25519";
    };

    settings.prod_wt = {
      HostName = "hostv2.westminsterteak.com";
      User = "admin";
      Port = 22100;
      SetEnv.TERM = "xterm-256color";
      IdentityFile = "~/.ssh/wt_ed25519";
    };

    settings.revprox_wt = {
      HostName = "hostv2.westminsterteak.com";
      User = "admin";
      Port = 22101;
      SetEnv.TERM = "xterm-256color";
      IdentityFile = "~/.ssh/wt_ed25519";
    };

    settings.staging_wt = {
      HostName = "hostv2.westminsterteak.com";
      User = "admin";
      Port = 22102;
      SetEnv.TERM = "xterm-256color";
      IdentityFile = "~/.ssh/wt_ed25519";
    };

    settings.legacy_wt = {
      HostName = "hostv2.westminsterteak.com";
      User = "admin";
      Port = 22103;
      SetEnv.TERM = "xterm-256color";
      IdentityFile = "~/.ssh/wt_ed25519";
    };

    settings.testing_wt = {
      HostName = "hostv2.westminsterteak.com";
      User = "admin";
      Port = 22104;
      SetEnv.TERM = "xterm-256color";
      IdentityFile = "~/.ssh/wt_ed25519";
    };
  };

  home-manager.users.may.home.packages = with pkgs; [
    chromium
    docker
    killall
    wayvnc
    wlr-randr
  ];

  home-manager.users.may.home.stateVersion = "26.11";
}
