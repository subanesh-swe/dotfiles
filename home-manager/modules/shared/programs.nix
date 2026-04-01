# ════════════════════════════════════════════════════════════════
# Shared Programs (Linux + Mac)
# Nix-managed tools used on both platforms.
# ════════════════════════════════════════════════════════════════
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    autojump  # directory jumping (oh-my-zsh autojump plugin)
    pyenv     # Python version manager
    # Note: zsh must be installed system-wide (apt/brew) for chsh to work.
    #   Home-manager manages zsh CONFIG (.zshrc, plugins, etc.), not the binary.
    # Note: oh-my-zsh + powerlevel10k are nix-managed via programs.zsh.oh-my-zsh
    # Note: nvm is a shell script, not in nixpkgs — manual install if needed
  ];

  # Atuin — Better shell history with fuzzy search & sync
  # Replaces: eval "$(atuin init zsh)" and eval "$(atuin init bash)"
  # Existing data (~/.local/share/atuin/) is preserved.
  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
    # Uncomment to customize (written to ~/.config/atuin/config.toml):
    # settings = {
    #   auto_sync = false;
    #   search_mode = "fuzzy";
    #   filter_mode = "global";
    #   style = "compact";
    # };
  };

  # Fzf — Fuzzy finder
  # Replaces oh-my-zsh "fzf" plugin.
  # Provides keybindings: Ctrl+T, Ctrl+R, Alt+C.
  # Note: Ctrl+R may be overridden by atuin.
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
  };
}
