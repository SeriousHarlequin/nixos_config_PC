{ pkgs, ... }:
{
  programs.alacritty = {
    enable = true;

    settings = {
      font.normal.family = "JetBrainsMono Nerd Font";
    };
  };

  home.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
}
