{ ... }:

{
  # Battery: percentage, charging state, time remaining (shown by DMS)
  services.upower.enable = true;

  # Power Saver / Balanced / Performance profiles
  services.power-profiles-daemon.enable = true;

  # Bluetooth (DMS has a Bluetooth panel)
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # Firmware updates (BIOS, Thunderbolt, ...) via `fwupdmgr`
  services.fwupd.enable = true;
}
