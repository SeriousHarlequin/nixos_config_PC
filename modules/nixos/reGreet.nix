{ config, lib, pkgs, ... }:
let
  cfg = config.hostConfig.greeter;
  colors = config.lib.stylix.colors.withHashtag;

  # A minimal niri just for the login screen. Unlike cage (ReGreet's default
  # compositor), niri can put the greeter on a chosen monitor.
  greeterNiriConfig = pkgs.writeText "greeter-niri.kdl" ''
    ${lib.optionalString (cfg.niriOutputs != null) (builtins.readFile cfg.niriOutputs)}

    input {
        keyboard {
            xkb {
                layout "${config.services.xserver.xkb.layout}"
            }
        }
    }

    layout {
        background-color "${colors.base00}"
    }

    hotkey-overlay {
        skip-at-startup
    }

    ${lib.optionalString (cfg.output != null) ''
      window-rule {
          open-on-output "${cfg.output}"
          open-fullscreen true
      }
    ''}

    // ReGreet exits after a successful login; then niri quits and greetd starts the session.
    spawn-sh-at-startup "${lib.concatStringsSep "; " (
      lib.optional (cfg.output != null) "niri msg action focus-monitor '${cfg.output}'"
      ++ [
        (lib.getExe config.services.displayManager.regreet.package)
        "niri msg action quit --skip-confirmation"
      ]
    )}"
  '';
in
{
  options.hostConfig.greeter = {
    output = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      example = "HKC OVERSEAS LIMITED 27E6QC 0000000000001";
      description = "niri name of the monitor the login screen appears on. null: niri picks one.";
    };

    niriOutputs = lib.mkOption {
      type = lib.types.nullOr lib.types.path;
      default = null;
      description = "niri output config (KDL) of this host, so the greeter uses the same monitor layout.";
    };
  };

  config = {
    services.displayManager.regreet.enable = true;
    environment.sessionVariables.XKB_DEFAULT_LAYOUT = config.services.xserver.xkb.layout;

    # Replaces the default `cage -s -d -- regreet` (set with mkDefault in the regreet module).
    services.greetd.settings.default_session.command =
      "${pkgs.dbus}/bin/dbus-run-session ${lib.getExe config.programs.niri.package} -c ${greeterNiriConfig}";
  };
}
