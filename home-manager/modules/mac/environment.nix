# ════════════════════════════════════════════════════════════════
# Mac Environment
# Session variables and PATH additions specific to macOS.
# ════════════════════════════════════════════════════════════════
{ ... }:
{
  home.sessionVariables = {
    # SSH agent socket (launchd plist)
    SSH_AUTH_SOCK = "$HOME/.ssh/ssh-agent.socket";

    # Compiler (clang from Xcode CLT)
    CC = "clang";
    CXX = "clang++";
  };

  home.sessionPath = [
    # Haskell
    "$HOME/.cabal/bin"

    # Homebrew LLVM
    "/opt/homebrew/opt/llvm/bin"

    # GNU make (Homebrew, overrides macOS built-in)
    "/opt/homebrew/opt/make/libexec/gnubin"

    # Postgres.app
    "$HOME/Applications/Postgres.app/Contents/Versions/latest/bin"

    # WezTerm terminal
    "$HOME/Applications/WezTerm.app/Contents/MacOS"
  ];
}
