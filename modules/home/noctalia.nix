{ config, lib, inputs, ... }:
let
  cfg = config.userConfig.noctalia;
in
{
  # `imports` can't depend on an option: the module system needs the list of modules
  # before it can evaluate any option. Importing only declares noctalia's options;
  # nothing is installed until programs.noctalia.enable is set below.
  imports = [ inputs.noctalia.homeModules.default ];

  options.userConfig.noctalia = {
    enable = lib.mkEnableOption "the noctalia shell (bar, launcher, lock screen, notifications)";
  };

  config = lib.mkIf cfg.enable {
    programs.noctalia = {
      enable = true;
      # Runs as a systemd user service that restarts after a crash.
      # So niri must not start it as well (no spawn-at-startup "noctalia").
      systemd.enable = true;
      settings = { };
    };
  };
}
