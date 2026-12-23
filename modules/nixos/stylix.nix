{ inputs, pkgs, ... }:
{
  imports = [ inputs.stylix.nixosModules.stylix ];

  stylix = {
    enable = true;
    polarity = "dark";

    # One of the schemes in ${pkgs.base16-schemes}/share/themes.
    base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyo-night-dark.yaml";

    # `fc-list : family` shows the names of installed fonts.
    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      sansSerif = {
        package = pkgs.dejavu_fonts;
        name = "DejaVu Sans";
      };
      serif = {
        package = pkgs.dejavu_fonts;
        name = "DejaVu Serif";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };

      # Point sizes per kind of program; these are Stylix's defaults.
      # sizes = {
      #   terminal = 12;
      #   applications = 12;
      #   desktop = 10;
      #   popups = 10;
      # };
    };

    # Mouse cursor for all apps (GTK, Qt, X11 apps, the login screen).
    # niri's own cursor is set from these values in modules/home/niriStyling.nix.
    # Themes in this package: Bibata-Modern-{Classic,Ice,Amber} (rounded),
    # Bibata-Original-* (sharp); Classic = black, Ice = white.
    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 20;
    };
  };
}
