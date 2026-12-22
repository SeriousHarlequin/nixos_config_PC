{ config, lib, ... }:
{
  programs.alacritty.settings.terminal.shell.program = lib.getExe config.programs.zsh.package;

  imports = [
    ../../modules/home
  ];

  home.stateVersion = "26.11";

  xdg.configFile."niri/config.kdl".source = ./config/niri.kdl;

  # necessary for using the nvim package manager
  xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.dotfiles/users/fabian/config/nvim";
}
