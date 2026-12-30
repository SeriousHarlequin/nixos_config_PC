{
  description = "PC System Configuration";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia";
    };
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... } @ inputs:
  {
    nixosConfigurations.vanguard = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/vanguard/configuration.nix
        home-manager.nixosModules.home-manager
      ];
    };

    # Dev-shell templates for new projects: `nix flake init -t ~/.dotfiles#rust`
    # (in an empty folder). `nix flake show ~/.dotfiles` lists them.
    templates =
      let
        # Every template gets the same next steps, printed after `nix flake init`.
        mkTemplate = name: description: {
          inherit description;
          path = ./templates/${name};
          welcomeText = ''
            # ${description}
            Next steps:
            - `git init && git add -A`  (flakes only see files known to git)
            - `direnv allow`            (loads the dev shell, now and on every cd)
            - commit `flake.lock` too, it pins the tool versions
          '';
        };
      in
      {
        c = mkTemplate "c" "C project";
        cpp = mkTemplate "cpp" "C++ project";
        python = mkTemplate "python" "Python project";
        rust = mkTemplate "rust" "Rust project";
        java = mkTemplate "java" "Java project";
        typst = mkTemplate "typst" "Typst document";
      };
  };
}
