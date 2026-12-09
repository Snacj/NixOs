{ ... }:

{
  imports = [
    ../../modules/nixos            # shared base (core, desktop, audio)
    ./hardware-configuration.nix

    ../../modules/nixos/gpu/intel.nix
    ../../modules/nixos/laptop.nix # battery, power profiles, bluetooth, fwupd

    # Deliberately NOT imported on the laptop:
    #   - ../../modules/nixos/gaming.nix   (no Steam)
    #   - lanzaboote / secure boot         (see boot loader below)
  ];

  networking.hostName = "voyager";

  # tailscale
  services.tailscale.enable = true;

  # Plain systemd-boot (no lanzaboote / secure boot on the laptop).
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
}
