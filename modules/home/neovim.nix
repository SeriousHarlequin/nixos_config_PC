{ config, lib, pkgs, ... }:
let
  cfg = config.userConfig.neovim;
in
{
  options.userConfig.neovim = {
    enable = lib.mkEnableOption "Neovim with language servers and tools from Nix";
  };

  # The Lua config itself is personal and linked from the user's home.nix.
  config = lib.mkIf cfg.enable {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      sideloadInitLua = true;

      extraPackages = with pkgs; [
        git
        gcc
        gnumake
        tree-sitter
        ripgrep
        fd
        wl-clipboard
        nixd
        nixfmt
        rustfmt
        lua-language-server
        stylua
        clang-tools # clangd + clang-format
        rust-analyzer
        jdt-language-server # jdtls
      ];
    };
  };
}
