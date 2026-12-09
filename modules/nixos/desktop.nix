{ pkgs, inputs, ... }:

{
  imports = [ inputs.dank-greeter.nixosModules.default ];

  # Hyprland compositor
  programs.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.x86_64-linux.hyprland;
    portalPackage = inputs.hyprland.packages.x86_64-linux.xdg-desktop-portal-hyprland;
  };

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
  };

  # User avatar / name in DMS
  services.accounts-daemon.enable = true;

  # Login manager: DMS greeter on greetd, running inside Hyprland.
  # Its look follows the "Greeter" settings in DMS: settings.json, session
  # state (wallpaper) and colors are copied from configHome every time greetd
  # starts, so changes made in DMS show up after a reboot / greetd restart.
  programs.dms-greeter = {
    enable = true;
    compositor.name = "hyprland"; # package taken from programs.hyprland.package
    configHome = "/home/snacj";
  };
}
