{
  inputs = {
    nixpkgs.url = "nixpkgs/nixpkgs-unstable";
    home-manager = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/home-manager";
    };
    hyprosd = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:Che-0129/hyprosd";
    };
    nixvim = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/nixvim";
    };
    firefox-nightly.url = "github:nix-community/flake-firefox-nightly";
    fcitx5-arc-dark-theme.url = "github:Che-0129/fcitx5-arc-dark-theme";
    disko = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/disko";
    };
  };
  outputs = inputs: {
    nixosConfigurations.nixos = inputs.nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        ./disko.nix
        inputs.disko.nixosModules.disko
        inputs.home-manager.nixosModules.home-manager {
          home-manager.extraSpecialArgs = { inherit inputs; };
        }
      ];
    };
  };
}
