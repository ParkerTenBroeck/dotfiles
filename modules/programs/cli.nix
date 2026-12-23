# default cli programs
{ pkgs, ...}: {
  imports = [
    ./chawan.nix
    ../editors
  ];
  
  home-manager.users.may.home.packages = with pkgs; [ 
    fastfetch
    
    wget
    
    tmux
    screen
    
    ripgrep
    bat
    file
    fd # find alternative
    cloc

    btop
    gdu # disk usage command
    dust # tree dir view (+ size)
    duf # better df
    
    ranger # file manager

    tldr # concise man
  ];
}
