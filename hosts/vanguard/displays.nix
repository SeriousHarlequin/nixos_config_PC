# Monitor layout of this machine.
# The layout belongs to the host, not to a user, so it is given to every
# home-manager user on this host via sharedModules. Each user's niri config
# picks it up with `include optional=true "outputs.kdl"`.
{ ... }:
{
  # Login screen (modules/nixos/reGreet.nix): same layout, on the main monitor.
  hostConfig.greeter = {
    niriOutputs = ./niri-outputs.kdl;
    output = "HKC OVERSEAS LIMITED 27E6QC 0000000000001";
  };

  home-manager.sharedModules = [
    {
      xdg.configFile."niri/outputs.kdl".source = ./niri-outputs.kdl;
      # Which screen is the TV; users opt in with userConfig.tvToggle.enable.
      userConfig.tvToggle.output = "Hisense Electric Co., Ltd. HISENSE 0x00000001";
    }
  ];
}
