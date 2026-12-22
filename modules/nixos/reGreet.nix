{ config, ... }:
{
  services.displayManager.regreet = {
    enable = true;
  };
  environment.sessionVariables.XKB_DEFAULT_LAYOUT = config.services.xserver.xkb.layout;
}
