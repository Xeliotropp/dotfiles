{
	description = "nixlarp";

	inputs = {
		nixpkgs.url="github:NixOS/nixpkgs/nixos-unstable";
    hyprscreenshot = {
      url = "github:hyprwm/hyprscreenshot";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    helium = {
      url = "github:AlvaroParker/helium-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

	};
	outputs = {self, nixpkgs, ...}@inputs: {
		nixosConfigurations.nixos = nixpkgs.lib.nixosSystem{
			system = "x86_64-linux";
      specialArgs = {inherit inputs;};
			modules = [./configuration.nix];
		};
	};
}
