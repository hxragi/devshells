{
  description = "Project devShell extending base devshells";

  inputs = {
    devshells.url = "github:hxragi/devshells";
    nixpkgs.follows = "devshells/nixpkgs";
  };

  outputs =
    { devshells, nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f system nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (
        system: pkgs: {
          default = devshells.devShells.${system}.default.overrideAttrs (old: {
            packages =
              (old.packages or [ ])
              ++ (with pkgs; [
                # Add project-specific packages here
              ]);
            shellHook = (old.shellHook or "") + ''
              # Add project-specific hooks here
            '';
          });
        }
      );
    };
}
