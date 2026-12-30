{
  description = "C project";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

  outputs = { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        # mkShell already brings a C compiler (gcc) and make.
        packages = with pkgs; [
          clang-tools # clangd (LSP) + clang-format
          bear # `bear -- make` writes compile_commands.json, so clangd knows the build flags
          gdb
          valgrind
        ];
      };
    };
}
