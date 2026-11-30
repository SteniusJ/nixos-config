{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hytale-launcher.url = "github:JPyke3/hytale-launcher-nix";

    # This and related are a placeholder fix for broken new discord canary which is blocking updates
    nixpkgs-old.url = "github:nixos/nixpkgs/3ec636362e1816bc2f0888fa0fa2c69f1bc9e504";
  };

  outputs = { self, nixpkgs, hytale-launcher, nixpkgs-old, ... }@inputs:
    let
      local = import /etc/nixos/local.nix;
      oldPkgs = import nixpkgs-old {
        system = "x86_64-linux";
        config.allowUnfree = true;
      };
    in {
    nixosConfigurations.steniusj = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {inherit inputs local;};
      modules = [
        ./configuration.nix
        inputs.home-manager.nixosModules.default
        {
          environment.systemPackages = [
            hytale-launcher.packages.x86_64-linux.default
            oldPkgs.discord-canary
          ];
        }
      ];
    };
  };
}
