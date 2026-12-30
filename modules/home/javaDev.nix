{ config, lib, pkgs, ... }:
let
  cfg = config.userConfig.javaDev;
in
{
  options.userConfig.javaDev = {
    enable = lib.mkEnableOption "Java development with IntelliJ IDEA";

    # A second option besides `enable`: which JDK to use, overridable per user,
    # e.g. userConfig.javaDev.jdk = pkgs.jdk21;
    jdk = lib.mkOption {
      type = lib.types.package;
      default = pkgs.jdk25;
      defaultText = lib.literalExpression "pkgs.jdk25";
      description = "JDK used for JAVA_HOME and offered to IntelliJ.";
    };
  };

  config = lib.mkIf cfg.enable {
    # Installs the JDK and sets JAVA_HOME.
    programs.java = {
      enable = true;
      package = cfg.jdk;
    };

    home.packages = with pkgs; [
      jetbrains.idea # free core; Ultimate features unlock with a JetBrains subscription
      maven
      gradle
    ];

    # The JDK's store path changes with every update, which would break the SDK set in
    # IntelliJ. This link keeps a stable path; IntelliJ also detects JDKs in ~/.jdks itself.
    home.file.".jdks/nix".source = "${cfg.jdk}/lib/openjdk";
  };
}
