# niri colors and cursor from Stylix.
#
# Stylix has no niri target, so this module writes them into
# ~/.config/niri/stylix.kdl itself. The user's niri config picks it up with
# `include optional=true "stylix.kdl"` after its `layout` section.
#
# config.lib.stylix.colors holds the 16 base16 colors of the scheme
# (base00 = background ... base0F); `withHashtag` gives them as "#rrggbb".
# Roles: base00-07 background to foreground, base08 red, base0A yellow,
# base0B green, base0D blue, base0E purple.
{ config, lib, ... }:
let
  cfg = config.userConfig.niriStyling;
  c = config.lib.stylix.colors.withHashtag;
  cursor = config.stylix.cursor;
in
{
  options.userConfig.niriStyling = {
    enable = lib.mkEnableOption "niri styling from Stylix (colors and cursor)";
  };

  # Only with Stylix: without it, config.lib.stylix has no colors to use.
  config = lib.mkIf (cfg.enable && config.stylix.enable) {
    xdg.configFile."niri/stylix.kdl".text = ''
      // Generated from the Stylix color scheme by modules/home/niriStyling.nix. Do not edit.
      layout {
          focus-ring {
              active-color "${c.base0D}"
              inactive-color "${c.base03}"
              urgent-color "${c.base08}"
          }
          border {
              active-color "${c.base0D}"
              inactive-color "${c.base03}"
              urgent-color "${c.base08}"
          }
          shadow {
              // Background color with ~44% opacity (hex alpha 70).
              color "${c.base00}70"
          }
          insert-hint {
              // Where a window will land while dragging; base0D at 50% opacity.
              color "${c.base0D}80"
          }
      }
      overview {
          backdrop-color "${c.base01}"
      }
    '' + lib.optionalString (cursor != null) ''
      // niri draws its own cursor and passes theme and size on to the apps it starts.
      cursor {
          xcursor-theme "${cursor.name}"
          xcursor-size ${toString cursor.size}
      }
    '';
  };
}
