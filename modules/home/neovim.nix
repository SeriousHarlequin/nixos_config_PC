{ config, pkgs, ... }:
{

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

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
      lua-language-server
      stylua
    ];
  };
}
