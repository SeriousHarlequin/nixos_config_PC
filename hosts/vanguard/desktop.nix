{ inputs, ... }:
{
  programs.niri.enable = true;
  home-manager = {
    users.fabian = {
      imports = [ inputs.noctalia.homeModules.default ];

      xdg.configFile."niri/config.kdl".source = ./niri.kdl;

      programs.noctalia = {
        enable = true;
        settings = { };
      };
    };
  };

  nix.settings = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWp0xNFQsBRglJzxWPp3dkU4="
    ];
  };
}
