{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    agenix.url = "github:ryantm/agenix";

    myFitnessApp.url = "github:jangawronski/myFitnessApp";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      zen-browser,
      agenix,
      myFitnessApp,
      ...
    }:
    {
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree.override {
        settings.formatter.nixfmt.options = [ "--strict" ];
      };

      nixosConfigurations = nixpkgs.lib.foldl' (
        configs: hostname:
        configs
        // {
          "${hostname}" = nixpkgs.lib.nixosSystem {
            specialArgs = { inherit hostname; };
            modules = [
              ./host/${hostname}/configuration.nix
              agenix.nixosModules.default
              {
                environment.systemPackages = [
                  agenix.packages.x86_64-linux.default
                  myFitnessApp.packages.x86_64-linux.default
                ];
              }
              home-manager.nixosModules.home-manager
              {
                home-manager = {
                  useGlobalPkgs = true;
                  useUserPackages = true;
                  users.user = import ./host/${hostname}/home.nix;
                  backupFileExtension = "backup";
                  extraSpecialArgs = { inherit zen-browser; };
                };
              }
            ];
          };
        }
      ) { } (builtins.attrNames (builtins.readDir ./host));
    };
}
