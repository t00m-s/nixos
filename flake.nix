{
  description = "Unified NixOS Config";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    home-manager.url = "github:nix-community/home-manager/release-25.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      formatter.${system} = pkgs.nixfmt-rfc-style;

      nixosConfigurations = {
        poldo = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [ ./laptop/configuration.nix ];
        };
        # Future machines go here:
        # workstation = nixpkgs.lib.nixosSystem { ... };
      };

      homeConfigurations = {
        "tommaso@poldo" = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = { inherit inputs; };
          modules = [ ./laptop/home.nix ];
        };
      };
    };
}
