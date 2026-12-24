{ lib, config, pkgs, ... }:
let
  cfg = config.userConfig.basicAppSuite;
in
{
  options.userConfig.basicAppSuite = {
    enable = lib.mkEnableOption "Enable common PC applications";
  };

  config = lib.mkIf cfg.enable {

    home.packages = with pkgs; [
      discord
      spotify
      karere
      thunderbird
      libreoffice
      # Spell checking and hyphenation. LibreOffice finds them in the user's profile
      # (its wrapper adds every profile's share/hunspell and share/hyphen to DICPATH).
      hunspellDicts.de_AT
      hunspellDicts.en_US
      hyphenDicts.de_AT
      hyphenDicts.en_US
    ];
  };

}
