{ config, lib, pkgs, ... }:
let
  cfg = config.userConfig.streamdeck;
in
{
  options.userConfig.streamdeck = {
    enable = lib.mkEnableOption "Stream Deck support via StreamController";
  };

  # Button layout and plugins are app state in ~/.var/app/com.core447.StreamController,
  # configured in the GUI, not here.
  config = lib.mkIf cfg.enable {
    home.packages = [ pkgs.streamcontroller ];

    # Runs in the background so the keys work without the window open.
    # Opening StreamController from the launcher shows the running instance.
    systemd.user.services.streamcontroller = {
      Unit = {
        Description = "StreamController (Stream Deck)";
        PartOf = [ "graphical-session.target" ];
        After = [ "graphical-session.target" ];
      };
      Service = {
        ExecStart = "${lib.getExe pkgs.streamcontroller} -b";
        Restart = "on-failure";
      };
      Install.WantedBy = [ "graphical-session.target" ];
    };
  };
}
