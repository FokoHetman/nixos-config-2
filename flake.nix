{
  description = "fokflakefokflakefokflakefokflakefokflakefokflakefokflakefokflakefokflakefokflakefokflake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }@inputs:
    let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    hostname = (builtins.fromJSON (builtins.readFile ./configuration.json)).networking.hostName;
    timezone = "Europe/Warsaw";
    inherit (self) outputs;
  in rec {
    nixosConfigurations."${hostname}" = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs hostname;};
	      modules = [
          ./configuration.nix
        ];
    };
  };
}
