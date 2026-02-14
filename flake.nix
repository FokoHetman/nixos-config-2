{
  description = "fokflakefokflakefokflakefokflakefokflakefokflakefokflakefokflakefokflakefokflakefokflake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, home-manager, nix-on-droid, ... }@inputs:
    let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    hostname = "unholypc";
    username = "antichrist";
    timezone = "Europe/Warsaw";
    inherit (self) outputs;
  in rec {
    nixosConfigurations."unholypc" = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs hostname;};
	      modules = [
          ./configuration.nix
        ];
    };
  };
}
