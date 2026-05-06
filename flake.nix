{
  description = "🔱 OMEGA - Elite NixOS Gaming Rice";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = { url = "github:nix-community/home-manager"; inputs.nixpkgs.follows = "nixpkgs"; };
    hyprland.url = "github:hyprwm/Hyprland";
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
  };

  outputs = { self, nixpkgs, home-manager, hyprland, chaotic, ... }@inputs:
  let
    system = "x86_64-linux";
  in {
    nixosConfigurations.omega = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = { inherit inputs; };
      modules = [
        { nixpkgs.config.allowUnfree = true; }
        chaotic.nixosModules.default
        ./hosts/omega/configuration.nix
        ./hosts/omega/hardware.nix
        ./modules/system/nvidia.nix
        ./modules/system/audio.nix
        ./modules/system/fonts.nix
        ./modules/system/locale.nix
        ./modules/gaming/steam.nix
        ./modules/gaming/gamemode.nix
        ./modules/gaming/performance.nix
        hyprland.nixosModules.default
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.omega = import ./home;
          home-manager.extraSpecialArgs = { inherit inputs; };
        }
      ];
    };
  };
}