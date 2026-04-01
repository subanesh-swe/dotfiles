# ════════════════════════════════════════════════════════════════
# Mac Zsh Configuration
#
# Ordering in generated .zshrc:
#   mkBefore (100):  p10k instant prompt           [shared/zsh.nix]
#   mkOrder  (150):  brew shellenv                 ← MUST be before oh-my-zsh (compinit needs FPATH)
#   HM internal:     autosuggestions (~500), oh-my-zsh (~600), fzf (~700),
#                    atuin (~900), syntax-highlighting (~1000)
#   mkOrder  (1300): ghcup, JAVA_HOME              ← after brew, before NVM/pyenv
#   mkOrder  (1400): p10k, NVM, pyenv              [shared/zsh.nix]
#   mkAfter  (1500): OpenSSL, LLVM, direnv, custom dev config, autojump
#
# Why this order matters:
#   - brew shellenv sets PATH + FPATH → oh-my-zsh needs FPATH for compinit
#   - brew --prefix commands need brew in PATH → ghcup/JAVA_HOME at 1300
#   - OpenSSL/LLVM use brew --prefix → at 1500, well after brew
#   - syntax-highlighting MUST be last plugin (HM handles this)
#   - atuin after fzf so atuin wins Ctrl+R
#
# Sources:
#   - Homebrew Shell Completion docs: "brew shellenv must be before oh-my-zsh"
#   - zsh-syntax-highlighting INSTALL.md: "must be last plugin sourced"
#   - Atuin docs: keybinding precedence = last-loaded wins
# ════════════════════════════════════════════════════════════════
{ lib, ... }:
{
  programs.zsh = {
    # ── Mac-only aliases ──
    shellAliases = {
      clearall = ''clear && printf "\e[3J"'';
    };

    initContent = lib.mkMerge [

      # ── Homebrew (mkOrder 150 — MUST be before oh-my-zsh) ──
      # oh-my-zsh calls compinit which needs FPATH from brew shellenv.
      # Per Homebrew docs: "eval brew shellenv must be called before sourcing oh-my-zsh"
      # Priority 150 = right after p10k instant prompt (100), before HM internals (~500+).
      # brew shellenv produces no console output, so safe after p10k instant prompt.
      (lib.mkOrder 150 ''
        # ── Homebrew (MUST be before oh-my-zsh for compinit/FPATH) ──
        eval "$(/opt/homebrew/bin/brew shellenv)"
      '')

      # ── Early init (mkOrder 1300 — after oh-my-zsh, before shared NVM/pyenv at 1400) ──
      # These need brew (initialized at 150) but don't need to be before oh-my-zsh.
      (lib.mkOrder 1300 ''
        # ── ghcup (Haskell toolchain manager) ──
        [ -f "$HOME/.ghcup/env" ] && . "$HOME/.ghcup/env"

        # ── JAVA_HOME via Homebrew ──
        export JAVA_HOME="$(brew --prefix openjdk)/libexec/openjdk.jdk/Contents/Home"
      '')

      # ── Late init (mkAfter 1500 — after shared NVM/pyenv at 1400) ──
      (lib.mkAfter ''
        # ── OpenSSL (via Homebrew) ──
        # Fixes: ld: warning: directory not found for option '-L/usr/local/opt/openssl/lib'
        export LDFLAGS="-L$(brew --prefix openssl)/lib $LDFLAGS"
        export CPPFLAGS="-I$(brew --prefix openssl)/include $CPPFLAGS"
        export PKG_CONFIG_PATH="$(brew --prefix openssl)/lib/pkgconfig:$PKG_CONFIG_PATH"

        # # OpenSSL with explicit version (uncomment if needed):
        # export LDFLAGS="-L$(brew --prefix openssl@3)/lib $LDFLAGS"
        # export CPPFLAGS="-I$(brew --prefix openssl@3)/include $CPPFLAGS"
        # export PKG_CONFIG_PATH="$(brew --prefix openssl@3)/lib/pkgconfig:$PKG_CONFIG_PATH"

        # ── LLVM (Default is 19.1.7_1) ──
        export LDFLAGS="-L/opt/homebrew/opt/llvm/lib $LDFLAGS"
        export CPPFLAGS="-I/opt/homebrew/opt/llvm/include $CPPFLAGS"

        # # LLVM 14 (Required for GHC 8.10.7, uncomment if needed):
        # export PATH="/opt/homebrew/opt/llvm@14/bin:$PATH"
        # export LDFLAGS="-L/opt/homebrew/opt/llvm@14/lib"
        # export CPPFLAGS="-I/opt/homebrew/opt/llvm@14/include"

        # # LLVM 12 (Required for GHC 8.10.7, uncomment if needed):
        # export PATH="/opt/homebrew/opt/llvm@12/bin:$PATH"
        # export LDFLAGS="-L/opt/homebrew/opt/llvm@12/lib -Wl,-rpath,/opt/homebrew/opt/llvm@12/lib $LDFLAGS"
        # export CPPFLAGS="-I/opt/homebrew/opt/llvm@12/include $CPPFLAGS"

        # ── direnv (active on Mac, commented on Linux) ──
        eval "$(direnv hook zsh)"

        # ── autojump via Homebrew (path differs from apt on Linux) ──
        [ -f /opt/homebrew/etc/profile.d/autojump.sh ] && . /opt/homebrew/etc/profile.d/autojump.sh

        # ── .devtools.sh (custom dev functions) ──
        [ -f ~/.devtools.sh ] && source ~/.devtools.sh
      '')
    ];
  };
}
