{
  description = "Java project";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

  outputs = { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        # The JDK sets JAVA_HOME inside the shell. In IntelliJ, choose the SDK the
        # shell prints with `echo $JAVA_HOME`, or ~/.jdks/nix for the system default.
        packages = with pkgs; [
          jdk25
          gradle
          maven
        ];
      };
    };
}
