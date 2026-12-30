{ pkgs, ... }:

{
  networking.hostName = "vanguard";

  imports =
    [
      ./hardware-configuration.nix
      ./displays.nix
      ../../users/fabian
      ../../modules/nixos
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10; # boot menu entries; /boot is only 1 GB
  boot.loader.efi.canTouchEfiVariables = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    wget
    alacritty
    firefox
    git
    nautilus
    claude-code
  ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.auto-optimise-store = true; # store identical files only once (hard links)
  system.stateVersion = "26.11"; # Did you read the comment?

}
