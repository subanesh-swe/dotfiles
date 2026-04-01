{
  description = "Home Manager configuration (Linux + Mac)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }:
  let
    # Auto-detect user/home from environment at switch-time.
    # Requires --impure flag (nix flakes are pure by default).
    currentUser = let u = builtins.getEnv "USER"; in if u != "" then u else "unknown";
    currentHome = let h = builtins.getEnv "HOME"; in if h != "" then h else "/home/${currentUser}";
  in
  {
    homeConfigurations = {
      # Usage: home-manager switch --flake .#linux --impure
      "linux" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        extraSpecialArgs = { hostUser = currentUser; hostHome = currentHome; };
        modules = [ ./hosts/linux.nix ];
      };

      # Usage: home-manager switch --flake .#mac --impure
      "mac" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.aarch64-darwin;
        extraSpecialArgs = { hostUser = currentUser; hostHome = currentHome; };
        modules = [ ./hosts/mac.nix ];
      };
    };
  };
}
