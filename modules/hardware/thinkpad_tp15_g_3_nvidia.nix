{ pkgs, config, ...}: {

    home-manager.users.may.home.packages = with pkgs; [
        nvtopPackages.nvidia
    ];
    
    hardware.graphics = {
        enable = true;
        enable32Bit = true;
    };

    services.xserver.videoDrivers = [ "modesetting" "nvidia" ];

    nixpkgs.config.nvidia.acceptLicense = true;

    hardware.nvidia = {
        modesetting.enable = true;
        nvidiaSettings = true;
        powerManagement.enable = false;
        powerManagement.finegrained = false;
        open = true;
        package = config.boot.kernelPackages.nvidiaPackages.stable;
        prime = {
            offload.enable = true;
            intelBusId = "PCI:0:2:0";
            nvidiaBusId = "PCI:1:0:0";
        };
    };
}
