{
  home-manager.users.may = { pkgs, ... }: {
    home.packages = [ pkgs.obs-studio ];
  };
}
