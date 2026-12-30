{ config, lib, ... }:
let
  enabled = config.userConfig;
in
{
  imports = [
    ../../modules/home
  ];

  # Which modules from modules/home this user uses. All of them are off by default.
  userConfig = {
    alacritty.enable = true;
    neovim.enable = true;
    niriStyling.enable = true;
    noctalia.enable = true;
    starship.enable = true;
    zoxide.enable = true;
    zsh.enable = true;
    gaming.enable = true;
    streamdeck.enable = true;
    tvToggle = {
      enable = true;
      steamBigPicture = true;
    };
    basicAppSuite.enable = true;
    terminalApps.enable = true;
    typst.enable = true;
    javaDev.enable = true;
    git.enable = true;
    devShells.enable = true;
  };

  home.stateVersion = "26.11";

  # Where this user's dotfiles flake lives; `nh os switch` etc. use it by default.
  home.sessionVariables.NH_FLAKE = "${config.home.homeDirectory}/.dotfiles";

  programs.git.settings.user = lib.mkIf enabled.git.enable {
    name = "Fabian Schaetzschock";
    email = "fabian@schaetzschock.at";
  };

  # Personal config files. Each one only applies while the module it belongs to is enabled.

  # zsh only in the terminal: the login shell stays bash.
  programs.alacritty.settings.terminal.shell.program =
    lib.mkIf enabled.zsh.enable (lib.getExe config.programs.zsh.package);

  # niri itself is enabled system-wide (modules/nixos/niri.nix), so this is always linked.
  xdg.configFile."niri/config.kdl".source = ./config/niri.kdl;

  # Out-of-store symlink so vim.pack can write its lockfile and Lua edits apply without a rebuild.
  xdg.configFile."nvim" = lib.mkIf enabled.neovim.enable {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.dotfiles/users/fabian/config/nvim";
  };
}
