{ host }: {
  imports = [ host ];

  fileSystems."/" = {
    device = "/dev/null";
    fsType = "ext4";
  };

  boot.loader.grub.devices = [ "/dev/null" ];
}
