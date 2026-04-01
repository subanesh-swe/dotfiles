# ════════════════════════════════════════════════════════════════
# Shared Environment (Linux + Mac)
# Session variables and PATH additions common to both platforms.
# ════════════════════════════════════════════════════════════════
{ ... }:
{
  home.sessionVariables = {
    # Allow Git to search across filesystem (mount) boundaries.
    # Required for VS Code Remote SSH on bind mounts.
    GIT_DISCOVERY_ACROSS_FILESYSTEM = "1";
  };

  home.sessionPath = [
    "$HOME/.local/bin"   # pip --user packages
    "$HOME/.atuin/bin"   # Atuin binary
    "$HOME/.pyenv/bin"   # Pyenv
  ];
}
