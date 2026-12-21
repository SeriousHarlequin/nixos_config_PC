{ lib, pkgs, ... }:
{
  imports = [
    ./neovim.nix
    ./noctalia.nix
  ];
}
