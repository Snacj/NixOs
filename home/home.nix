{ config, pkgs, lib, hostName, ... }:

let
  # Common Packages each Host shares
  commonPackages = with pkgs; [
    # terminal
    ghostty
    fastfetch
    tmux

    # editor
    neovim
    # rust toolchain for blink.cmp's native fuzzy matcher build
    rustc
    cargo
    gcc

    # language servers
    emmet-ls
    jdt-language-server
    lua-language-server
    tree-sitter
    typescript-language-server
    vscode-langservers-extracted # html, css
    zls

    # launcher
    fuzzel

    # browser
    firefox
    tor-browser

    # apps
    keepassxc
    pavucontrol
    kdePackages.dolphin
    mcaselector
    obsidian

    # utilities
    bat
    # btop
    claude-code
    cloc
    cloudflared
    fd
    ffmpeg
    fzf
    htop
    lazygit
    localsend
    inetutils
    lftp
    nwg-displays
    ripgrep
    tree
    unzip
    usbutils
    zip

    # wayland tools
    wayscriber
    wl-clipboard
    grim
    slurp
    swappy

    # hypr ecosystem (wallpaper / idle / lock come from DMS)
    hyprpicker

    # media / brightness
    playerctl
    brightnessctl
    gimp

    # social
    discord
    vesktop
  ];

  # Host Specific Packages
  hostPackages = {
    oss = with pkgs; [
      prismlauncher
      podman-compose # podman itself is enabled system-wide in hosts/oss
      bambu-studio
    ];
  };
in
{
  imports = [
    ./shell.nix
    ./hyprland.nix
    ./dms.nix
    ./programs.nix
  ];

  home.username = "snacj";
  home.homeDirectory = "/home/snacj";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  # Packages: shared base + whatever this host opts into.
  home.packages = commonPackages ++ (hostPackages.${hostName} or [ ]);

  # Cursor
  home.pointerCursor.enable = true;
  home.pointerCursor = {
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;
    size = 24;
    gtk.enable = true;
  };

  # Icon theme (DMS/Qt reads it via the gtk3 platform theme; an unset or
  # missing theme breaks tray icons like wayscriber's).
  gtk = {
    enable = true;
    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
  };

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  # gpg
  programs.gpg = {
    enable = true;
  };

  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-curses;
    defaultCacheTtl = 600;
    maxCacheTtl = 7200;
  };
}
