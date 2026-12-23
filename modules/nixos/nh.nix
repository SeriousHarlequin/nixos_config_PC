# nh: a friendlier front end for nixos-rebuild and garbage collection.
#   nh os switch   build, show what changes (via nvd), ask, activate
#   nh os test     activate without making it the boot default
#   nh clean all   remove old generations and unused store paths
#
# Which flake `nh os` uses comes from NH_FLAKE, set per user (it depends on where
# that user keeps the dotfiles), e.g. in users/<name>/home.nix.
{ ... }:
{
  programs.nh = {
    enable = true;

    # Weekly cleanup: keep every generation from the last 7 days, and at least 5.
    # Old generations are what the boot menu offers to roll back to.
    clean = {
      enable = true;
      extraArgs = "--keep-since 7d --keep 5";
    };
  };
}
