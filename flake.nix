{
  description = "chilipizdrick's dotfiles";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    happ-nix.url = "github:d4hl/happ-nix/release";
    hijacker.url = "github:chilipizdrick/hijacker";
    wroomer.url = "github:chilipizdrick/wroomer";
  };

  outputs = {
    self,
    nixpkgs,
    ...
  } @ inputs: let
    lib = import ./lib.nix nixpkgs.lib;
  in
    {
      inherit lib;
      packages = lib.forEachSystem (system: import ./packages nixpkgs.legacyPackages.${system});
    }
    // (lib.importHostsConfig ./hosts inputs);
}
