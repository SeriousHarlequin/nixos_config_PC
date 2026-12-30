{ config, lib, ... }:
let
  cfg = config.userConfig.git;
in
{
  options.userConfig.git = {
    enable = lib.mkEnableOption "git with short aliases, and the GitHub CLI as credential helper";
  };

  # Name and email are personal: set programs.git.settings.user in the user's home.nix.
  config = lib.mkIf cfg.enable {
    programs.git = {
      enable = true;
      settings = {
        alias = {
          st = "status";
          sw = "switch";
          co = "checkout";
          br = "branch";
          ci = "commit";
          cm = "commit -m";
          amend = "commit --amend --no-edit";
          aa = "add --all";
          d = "diff";
          ds = "diff --staged";
          unstage = "restore --staged";
          lg = "log --oneline --graph --decorate --all";
          last = "log -1 --stat";
        };

        init.defaultBranch = "main";
        push.autoSetupRemote = true; # first `git push` of a new branch sets its upstream
      };
    };

    # gh: GitHub from the terminal (PRs, issues, repos). With gitCredentialHelper
    # (on by default), git asks gh for the token when pushing to github.com over HTTPS.
    # One-time setup: `gh auth login`.
    programs.gh = {
      enable = true;
      settings.git_protocol = "https";
    };
  };
}
