{ config, lib, pkgs, ... }:
let
  cfg = config.userConfig.terminalApps;
in
{
  options.userConfig.terminalApps = {
    enable = lib.mkEnableOption "terminal applications (fastfetch, btop, yazi, wiremix, nix-tree)";
  };

  # nmtui (network settings in the terminal) is not listed here: it is part of
  # NetworkManager, which the system already installs (networking.networkmanager.enable).
  config = lib.mkIf cfg.enable {
    programs.fastfetch.enable = true; # system info with the distro logo
    programs.btop.enable = true; # system monitor; colors come from Stylix

    # File manager with previews; colors from Stylix. The shell function `y` opens it
    # and changes into the folder you were in when you quit (plain `yazi` doesn't).
    programs.yazi.enable = true;

    programs.wiremix.enable = true; # PipeWire mixer: outputs, inputs, volume per app

    home.packages = with pkgs; [
      nix-tree # browse what a system or package depends on, and how big it is
      tree
    ];
  };
}
