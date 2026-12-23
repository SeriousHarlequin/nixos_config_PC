{ lib, config, pkgs, ... }:
let
  cfg = config.userConfig.basicAppSuite;
in
{
  options.userConfig.basicAppSuite = {
    enable = lib.mkEnableOption "Enable common PC applications";
  };

  config = lib.mkIf cfg.enable {

    home.packages = with pkgs; [
      discord
      spotify
      karere
      thunderbird
    ];
  };

}
