{ pkgs, ...}: {
    imports = [
        ((builtins.getFlake "github:nyakase/aerothemeplasma-nix/26.11").nixosModules.aerothemeplasma-nix)
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    boot.plymouth.enable = true;
    services.displayManager.sddm.enable = true;
    services.desktopManager.plasma6.enable = true;
    services.displayManager.defaultSession = "aerothemeplasma";

    programs.aeroshell = {
        enable = true;
        fonts.segoe.enable = true;
        polkit.enable = true;
        aerothemeplasma = {
            enable = true;
            sddm.enable = true;
            plymouth.enable = true;
        };
    };
} 
