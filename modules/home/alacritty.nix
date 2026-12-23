{ config, lib, ... }:
let
  cfg = config.userConfig.alacritty;
in
{
  options.userConfig.alacritty = {
    enable = lib.mkEnableOption "the Alacritty terminal";
  };

  # Font and colors come from Stylix (modules/nixos/stylix.nix).
  config = lib.mkIf cfg.enable {
    programs.alacritty.enable = true;
  };
}
