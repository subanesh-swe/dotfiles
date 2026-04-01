# ╔══════════════════════════════════════════════════════════════╗
# ║  Linux Host Configuration                                   ║
# ║  User/home are passed from flake.nix via extraSpecialArgs   ║
# ╚══════════════════════════════════════════════════════════════╝
{ hostUser, hostHome, ... }:
{
  imports = [
    ../modules/shared/zsh.nix
    ../modules/shared/bash.nix
    ../modules/shared/programs.nix
    ../modules/shared/environment.nix
    ../modules/linux/zsh.nix
    ../modules/linux/bash.nix
    ../modules/linux/environment.nix
  ];

  home.username = hostUser;
  home.homeDirectory = hostHome;
  home.stateVersion = "24.11"; # Set once, NEVER update
  programs.home-manager.enable = true;
}
