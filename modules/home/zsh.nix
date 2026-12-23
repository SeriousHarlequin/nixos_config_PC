{ config, lib, ... }:
let
  cfg = config.userConfig.zsh;
in
{
  options.userConfig.zsh = {
    enable = lib.mkEnableOption "zsh with autosuggestions, syntax highlighting and history search";
  };

  config = lib.mkIf cfg.enable {
    programs.zsh = {
      enable = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      historySubstringSearch.enable = true;
    };
  };
}
