{ config, lib, ... }:
let
  cfg = config.userConfig.devShells;
  # direnv hooks into shells that home-manager manages (same check as zoxide/starship).
  managedShells = lib.filter (shell: config.programs.${shell}.enable) [ "bash" "zsh" "fish" "nushell" ];
in
{
  options.userConfig.devShells = {
    enable = lib.mkEnableOption "per-project dev shells (direnv + nix-direnv)";
  };

  # In a project folder: a flake.nix with a devShell, and a .envrc containing `use flake`.
  # `direnv allow` once; from then on cd-ing into the folder loads the shell, leaving unloads it.
  config = lib.mkIf cfg.enable {
    assertions = [
      {
        assertion = managedShells != [ ];
        message = "userConfig.devShells needs a shell managed by home-manager, e.g. userConfig.zsh.enable = true;";
      }
    ];

    programs.direnv = {
      enable = true;
      # Caches the evaluated shell and keeps it from being garbage-collected,
      # so entering a folder is instant and `nh clean` doesn't delete project tools.
      nix-direnv.enable = true;
      # Only the "loading" line, not the full list of changed variables.
      config.global.hide_env_diff = true;
      # Globally git-ignore the .direnv/ cache folder, if this user's git is managed.
      enableGitIntegration = config.programs.git.enable;
    };
  };
}
