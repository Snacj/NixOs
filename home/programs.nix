{ config, pkgs, ... }:

{
  # Ghostty
  # other themes:
  # theme = IBM 5153 CGA (Black)

  xdg.configFile."ghostty/config".text = ''
    font-family = JetBrainsMono Nerd Font
    theme = Gruvbox Material
    confirm-close-surface = false
  '';

  # Tmux
  programs.tmux = {
    enable = true;
    shell = "${pkgs.fish}/bin/fish";
    extraConfig = builtins.readFile ./.config/tmux.conf;
  };

  # Git
  programs.git = {
    enable = true;
    settings = {
      user.name = "Snacj";
      user.email = "0xSnacj@proton.me";
      init.defaultBranch = "main";
    };
  };

  # SSH
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        AddKeysToAgent = "yes";
      };
      "github.com" = {
        Hostname = "github.com";
        User = "git";
        IdentityFile = "~/.ssh/id_ed25519";
      };
    };
  };

  # BTOP
  programs.btop = {
    enable = true;
    package = pkgs.btop.override { rocmSupport = true; };
  };
}
