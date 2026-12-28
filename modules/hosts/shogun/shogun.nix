# ------------------------------------------------------------------------------------------
# Setup for a single machine, importing only the necessary modules.
# ------------------------------------------------------------------------------------------

{
  inputs,
  self,
  lib,
  ...
}: {
  # ----- Modules -----
  flake.nixosConfigurations.shogun = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
			### Desktop manager ###
      # kde
      # mango
      full-noctalia

      ### Modules ###
      app-image
      audio
      common
      game-dev
      gaming
      japanese-mozc
      locale
      mika
      networking
      nix-ld
      nix-config
      nvidia
      printing
      python
      rust
      shell-aliases
      # stylix
      sops
      unstable-overlay
    ]
    ++ [
      self.nixosModules.shogun
    ];
  };

  # ----- Host Setup -----
  flake.nixosModules.shogun = {
    networking.hostName = "shogun";
    system.stateVersion = "26.05";

    # ----- Hardware Config -----
    boot = {
      initrd.availableKernelModules = [
        "nvme"
        "xhci_pci"
        "ahci"
        "usbhid"
        "usb_storage"
        "uas"
        "sd_mod"
      ];
      initrd.kernelModules = [ ];
      kernelModules = [ "kvm-amd" ];
      extraModulePackages = [ ];
    };
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    hardware.cpu.amd.updateMicrocode = true;

    # ----- Disks -----
    boot.supportedFilesystems = [ "ntfs" ];

    # System
    fileSystems."/" = {
      device = "/dev/disk/by-uuid/3ecbe42b-4860-46ca-8494-9fbc1143e129";
      fsType = "btrfs";
    };

    fileSystems."/home" = {
      device = "/dev/disk/by-uuid/3ecbe42b-4860-46ca-8494-9fbc1143e129";
      fsType = "btrfs";
      options = [ "subvol=home" ];
    };

    fileSystems."/nix" = {
      device = "/dev/disk/by-uuid/3ecbe42b-4860-46ca-8494-9fbc1143e129";
      fsType = "btrfs";
      options = [ "subvol=nix" ];
    };

    fileSystems."/boot" = {
      device = "/dev/disk/by-uuid/F77E-6B32";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };

    # M2-btrfs
    fileSystems."/mnt/nvme0n1p2" = {
      device = "/dev/disk/by-uuid/425abde1-51d6-471b-9b9e-5797780c0153";
      fsType = "btrfs";
      options = [ "x-gvfs-show" "x-gvfs-name=M2-btrfs" ]; # %20 for spaces
    };
    
    # Datas (NTFS)
    fileSystems."/mnt/sdb2" = {
      device = "/dev/disk/by-uuid/A6CC30C2CC308F15";
      fsType = "ntfs3";
      options = [ "x-gvfs-show" "x-gvfs-name=Datas" ];
    };

    # ----- Swap (optional) -----
    # Add swap device for allowing to store "cold" pages of virtual RAM memory in a swap file
    #swapDevices = [{
    #  device = "/var/lib/swapfile";
    #  size = 16 * 1024; # 16 GiB
    #}];
  };
}
