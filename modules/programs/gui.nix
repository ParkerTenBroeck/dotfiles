{ pkgs, ...}: {
  
  imports = [
    ./kitty.nix
    ../services/udisks2.nix
  ];

  home-manager.users.may = { config, lib, pkgs, ... }: {
    
    programs.vscode = {
      package = pkgs.vscode.fhs;
      enable = true;
    };

    home.packages = with pkgs; [
      firefox               # browser
      kdePackages.dolphin   # gui file manager
      imv                   # image viewer
      file-roller           # archive manager
      gnome-disk-utility
      vlc                   # video player
    ];
  };
}
