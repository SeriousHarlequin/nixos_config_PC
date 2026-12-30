{ config, lib, pkgs, ... }:
let
  anyUserStreamdeck = lib.any
    (user: user.userConfig.streamdeck.enable)
    (lib.attrValues config.home-manager.users);
in
{
  config = lib.mkIf anyUserStreamdeck {
    # udev rules ship with the package (etc/udev/rules.d): they tag every Stream Deck
    # model with "uaccess", so the logged-in user may talk to the device without root.
    services.udev.packages = [ pkgs.streamcontroller ];
  };
}
