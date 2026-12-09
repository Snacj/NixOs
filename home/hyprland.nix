{ config, pkgs, lib, inputs, hostName, ... }:

let
  repo = "${config.home.homeDirectory}/nixos-config";
in
{
  # Hyprland
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = true;
    package = inputs.hyprland.packages.x86_64-linux.hyprland;
  };

  # Wallpaper, idle and lock screen are handled by DMS (see dms.nix).
  xdg.configFile."hypr/hyprland.lua".source = ./.config/hyprland.lua;

  # per-host layout for require("monitors"); out-of-store so nwg-displays can write it
  xdg.configFile."hypr/monitors.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${repo}/home/hosts/${hostName}/monitors.lua";
}
