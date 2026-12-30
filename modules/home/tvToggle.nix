{ config, lib, pkgs, ... }:
let
  cfg = config.userConfig.tvToggle;

  # Turns the TV on/off and keeps that across reboots: "off" is written to
  # ~/.config/niri/overrides.kdl (a normal file, not from the Nix store),
  # which niri reloads live and includes before outputs.kdl.
  tv-toggle = pkgs.writeShellApplication {
    name = "tv-toggle";
    text = ''
      file="''${XDG_CONFIG_HOME:-$HOME/.config}/niri/overrides.kdl"

      is_off() { grep -qF '"${cfg.output}"' "$file" 2>/dev/null; }
      turn_on() { : > "$file"; }
      turn_off() { printf 'output "%s" {\n    off\n}\n' '${cfg.output}' > "$file"; }

      case "''${1:-toggle}" in
        on) turn_on ;;
        off) turn_off ;;
        toggle) if is_off; then turn_on; else turn_off; fi ;;
        status) if is_off; then echo off; else echo on; fi ;;
        *) echo "usage: tv-toggle [on|off|toggle|status]" >&2; exit 1 ;;
      esac
    '';
  };

  # Turns the TV on, waits until niri has enabled it, then opens Big Picture.
  # Placement on the TV is done by the window rule in tv.kdl below.
  steam-tv = pkgs.writeShellApplication {
    name = "steam-tv";
    runtimeInputs = [ tv-toggle pkgs.jq ]; # steam comes from the system PATH
    text = ''
      tv-toggle on
      for _ in $(seq 50); do
        niri msg -j outputs | jq -e --arg name '${cfg.output}' \
          '.[] | select("\(.make) \(.model) \(.serial // "Unknown")" == $name) | .logical != null' \
          > /dev/null && break
        sleep 0.1
      done
      steam steam://open/bigpicture
    '';
  };
in
{
  options.userConfig.tvToggle = {
    enable = lib.mkEnableOption "the tv-toggle command (TV on/off that survives reboots)";

    output = lib.mkOption {
      type = lib.types.str;
      example = "Hisense Electric Co., Ltd. HISENSE 0x00000001";
      description = ''
        niri name of the TV output, as in `niri msg outputs` (make, model, serial).
        Usually set by the host, since the TV belongs to the machine.
      '';
    };

    steamBigPicture = lib.mkEnableOption "the steam-tv command (Steam Big Picture fullscreen on the TV)";
  };

  config = lib.mkIf cfg.enable {
    home.packages = [ tv-toggle ] ++ lib.optional cfg.steamBigPicture steam-tv;

    # Generated here because it needs the output name; niri.kdl includes it.
    xdg.configFile."niri/tv.kdl" = lib.mkIf cfg.steamBigPicture {
      text = ''
        window-rule {
            match app-id="^steam$" title="^Steam Big Picture Mode$"
            open-on-output "${cfg.output}"
            open-fullscreen true
        }
      '';
    };
  };
}
