{
  den.aspects.nausicaa.nixos = {
    fileSystems = {
      # OS drive (1TB nvme)
      "/boot" = {
        device = "/dev/disk/by-uuid/F573-C24A";
        fsType = "vfat";
        options = [
          "fmask=0077"
          "dmask=0077"
        ];
      };
      "/" = {
        device = "/dev/disk/by-uuid/cd554d13-fa58-43d7-a4d4-7bc3762af260";
        fsType = "xfs";
      };

      # Data drive (2TB nvme)
      "/data" = {
        device = "/dev/disk/by-uuid/f551872a-5f92-45d1-b6d8-969ca6482b8d";
        fsType = "xfs";
      };
    };

    swapDevices = [
      {
        device = "/var/lib/swapfile";
        size = 32 * 1024;
      }
    ];
  };
}
