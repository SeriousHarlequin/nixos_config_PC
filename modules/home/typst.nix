{ config, lib, pkgs, ... }:
let
  cfg = config.userConfig.typst;
in
{
  options.userConfig.typst = {
    enable = lib.mkEnableOption "Typst (compiler, PDF viewer, Neovim support)";
  };

  config = lib.mkIf cfg.enable {
    home.packages = [ pkgs.typst ]; # `typst compile` / `typst watch` in the terminal

    # PDF viewer with vim keys; reloads the file when it changes. Colors from Stylix.
    programs.zathura.enable = true;

    # Editor support, only if this user has Neovim. Lists from several modules are merged,
    # so this adds to the packages in neovim.nix instead of replacing them.
    programs.neovim.extraPackages = lib.mkIf config.userConfig.neovim.enable [
      pkgs.tinymist # language server (completion, errors, PDF export on save)
      pkgs.typstyle # formatter, used by conform
    ];
  };
}
