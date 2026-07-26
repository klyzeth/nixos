{
  description = "NixOS Flake Configuration";

  inputs = {
    # Bypasses the GitHub REST API rate limits
    nixpkgs.url = "https://github.com/nixos/nixpkgs/archive/nixos-unstable.tar.gz";
  };

  outputs = { self, nixpkgs, ... }@inputs: {
    nixosConfigurations = {
      nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hardware-configuration.nix
          ./configuration.nix
        ];
      };
    };
  };
}
