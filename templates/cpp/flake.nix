{
  description = "C++ project";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

  outputs = { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        # mkShell already brings a C/C++ compiler (gcc) and make.
        packages = with pkgs; [
          cmake # with -DCMAKE_EXPORT_COMPILE_COMMANDS=ON, clangd knows the build flags
          ninja
          clang-tools # clangd (LSP) + clang-format
          gdb
          valgrind
        ];
      };
    };
}
