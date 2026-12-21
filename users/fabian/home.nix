{ ... }:
{

  imports = [
    ../../modules/home
  ];

  home.stateVersion = "26.11";

  xdg.configFile."niri/config.kdl".source = ./niri.kdl;
}
