{ ... }:
{
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    open = true;
    nvidiaSettings = false;
  };

  environment.sessionVariables.NIXOS_OZONE_WL = "1"; # To avoid issues with Electron apps
}
