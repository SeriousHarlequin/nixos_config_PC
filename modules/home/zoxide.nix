{ config, lib, ... }:
let
  cfg = config.userConfig.zoxide;
  # zoxide only hooks into shells that home-manager manages (programs.<shell>.enable).
  managedShells = lib.filter (shell: config.programs.${shell}.enable) [ "bash" "zsh" "fish" "nushell" ];
in
{
  options.userConfig.zoxide = {
    enable = lib.mkEnableOption "zoxide (replaces cd with a cd that remembers folders)";
  };

  config = lib.mkIf cfg.enable {
    assertions = [
      {
        assertion = managedShells != [ ];
        message = ''
          userConfig.zoxide is enabled, but home-manager manages no shell, so zoxide would be
          installed without ever being hooked in. Enable one, e.g. userConfig.zsh.enable = true;
        '';
      }
    ];

    programs.zoxide = {
      enable = true;
      options = [ "--cmd" "cd" ];
    };
  };
}
