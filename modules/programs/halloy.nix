{
  home-manager.users.may = { pkgs, ... }: {
    home.packages = [ pkgs.halloy ];
  };
}
