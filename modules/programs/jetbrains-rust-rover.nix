{
  home-manager.users.may = { pkgs, ... }: {
    home.packages = [ pkgs.jetbrains.rust-rover ];
  };
}
