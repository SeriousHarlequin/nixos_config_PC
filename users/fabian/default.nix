{ ... }:
{
  users.users = {
    "fabian" = {
      isNormalUser = true;
      description = "Fabian";
      extraGroups = [ "networkmanager" "wheel" ];
    };
  };

  home-manager.users.fabian.imports = [ ./home.nix ];
}
