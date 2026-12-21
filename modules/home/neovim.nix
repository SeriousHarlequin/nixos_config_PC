{ config, pkgs, ... }:
{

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
}
