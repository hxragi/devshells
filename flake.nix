{
  description = "Reusable Nix devShells and project templates";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      rust-overlay,
    }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems =
        f:
        nixpkgs.lib.genAttrs systems (
          system:
          f (
            import nixpkgs {
              inherit system;
              overlays = [ rust-overlay.overlays.default ];
            }
          )
        );
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            git
            just
          ];
        };

        rust = import ./shells/rust.nix { inherit pkgs; };
        python = import ./shells/python.nix { inherit pkgs; };
        java = import ./shells/java.nix { inherit pkgs; };
        go = import ./shells/go.nix { inherit pkgs; };
      });

      templates = {
        custom = {
          path = ./templates/custom;
          description = "Minimal flake extending a base devShell via overrideAttrs";
        };
      };
    };
}
