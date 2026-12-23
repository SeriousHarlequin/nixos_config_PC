{ lib, config, pkgs, ... }:
let
  cfg = config.userConfig.gaming;
in
{
  options.userConfig.gaming = {
    enable = lib.mkEnableOption "basic gaming applications";
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      heroic
      lutris
      prismlauncher
    ];
  };
}
