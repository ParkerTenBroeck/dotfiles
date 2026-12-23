{ pkgs, ... }:

{
  # assorted stuff until I decide where it goes
  home-manager.users.may = { pkgs, ... }: {
    home.packages = with pkgs; [
      openjdk21
      spotify
      # jetbrains.idea
      obs-studio
      discord
      # jetbrains.rust-rover
      halloy
      dino
    ];
  };
}
