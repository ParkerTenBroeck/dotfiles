{
  home-manager.users.may = { pkgs, ... }: {
    home.packages = [ pkgs.spotify ];
  };
}
