{ config, lib, ... }:
let
  cfg = config.userConfig.starship;
  # Starship only hooks into shells that home-manager manages (programs.<shell>.enable).
  managedShells = lib.filter (shell: config.programs.${shell}.enable) [ "bash" "zsh" "fish" "nushell" ];
in
{
  options.userConfig.starship = {
    enable = lib.mkEnableOption "the Starship prompt";
  };

  config = lib.mkIf cfg.enable {
    assertions = [
      {
        assertion = managedShells != [ ];
        message = ''
          userConfig.starship is enabled, but home-manager manages no shell, so the prompt
          would be installed without ever being shown. Enable one, e.g. userConfig.zsh.enable = true;
        '';
      }
    ];

    programs.starship = {
      enable = true;
      settings.add_newline = false;
    };
  };
}
