{ ... }:
{
  users.users = {
    "fabian" = {
      isNormalUser = true;
      description = "default user";
      extraGroups = [ "networkmanager" "wheel" ];
    };
  };

  home-manager.users.fabian.imports = [ ./home.nix ];
}
