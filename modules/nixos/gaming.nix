{ config, lib, ... }:
let
  anyUserGames = lib.any
    (user: user.userConfig.gaming.enable)
    (lib.attrValues config.home-manager.users);
in
{
  config = lib.mkIf anyUserGames { # Active if at least one user has userConfig.gaming.enable = true;
    programs.steam.enable = true;
    programs.gamemode.enable = true;   # performance mode while a game is running
  };
}
