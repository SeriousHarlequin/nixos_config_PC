{
  description = "Python project";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

  outputs = { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        packages = with pkgs; [
          # Python libraries come from nixpkgs here, not pip: pip-installed packages with
          # compiled parts often fail on NixOS because they expect libraries in /usr/lib.
          (python3.withPackages (ps: with ps; [
            # requests
            # numpy
          ]))
          pyright # LSP
          ruff # linter + formatter
        ];
      };
    };
}
