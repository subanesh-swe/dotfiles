# ════════════════════════════════════════════════════════════════
# Shared Zsh Configuration (Linux + Mac)
# Oh My Zsh, Powerlevel10k, NVM, Pyenv, autosuggestions,
# syntax highlighting — identical on both platforms.
#
# All tools installed via nix — no manual apt/brew/git needed.
# ════════════════════════════════════════════════════════════════
{ pkgs, lib, ... }:
{
  programs.zsh = {
    enable = true;

    # ── Autosuggestions ──
    # Nix-managed, replaces oh-my-zsh plugin (no manual git clone).
    autosuggestion.enable = true;

    # ── Syntax Highlighting ──
    # Nix-managed. Home-manager sources this last in .zshrc (correct ordering).
    syntaxHighlighting.enable = true;

    # ── Oh My Zsh ──
    oh-my-zsh = {
      enable = true;
      # Theme is disabled here — we source powerlevel10k directly below
      # because the nix package layout doesn't match oh-my-zsh's expected
      # $ZSH_CUSTOM/themes/powerlevel10k/ directory structure.
      theme = "";
      plugins = [
        "git"
        "autojump"
        # fzf: handled by programs.fzf (enableZshIntegration)
        # autosuggestions & syntax-highlighting: handled by home-manager natively
      ];
    };

    # ── Zsh env (.zshenv — sourced for ALL shells) ──
    # zsh sources .zshenv for *every* invocation, including the
    # non-interactive, non-login shell that `ssh host <cmd>` runs — which
    # never touches .zshrc. Tools that probe a host over a one-shot ssh
    # (e.g. `ssh host nix-instantiate --eval builtins.currentSystem`)
    # otherwise see no Nix on PATH and fail with exit 127, even though
    # interactive `ssh host` logins work. Put Nix on PATH here too.
    envExtra = ''
      if [ -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
        . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
      fi
    '';

    # ── Zsh init content ──
    initContent = lib.mkMerge [

      # ── Nix + Powerlevel10k instant prompt (MUST be at the top of .zshrc) ──
      (lib.mkBefore ''
        # Ensure nix is in PATH (needed for root and fresh shells)
        if [ -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
          . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
        fi

        if [[ -r "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh" ]]; then
          source "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh"
        fi
      '')

      # ── Shared init (runs after oh-my-zsh, before platform-specific) ──
      # mkOrder 1400 so platform-specific mkAfter (1500) comes after this.
      (lib.mkOrder 1400 ''
        # ── Powerlevel10k theme (nix-managed, no git clone needed) ──
        source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme

        # ── Powerlevel10k config ──
        # To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
        [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

        # ── NVM (Node Version Manager) ──
        # nvm is a shell script, not in nixpkgs — manual install if needed:
        #   curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
        export NVM_DIR="$HOME/.nvm"
        [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
        [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

        # ── Pyenv (installed via nix in programs.nix) ──
        # pyenv-virtualenv is NOT in nixpkgs — only init if plugin exists.
        if command -v pyenv &>/dev/null; then
          export PYENV_ROOT="$HOME/.pyenv"
          eval "$(pyenv init - zsh)"
          # pyenv-virtualenv (optional — install manually if needed:
          #   git clone https://github.com/pyenv/pyenv-virtualenv.git \
          #     $(pyenv root)/plugins/pyenv-virtualenv)
          if pyenv commands | grep -q virtualenv-init; then
            eval "$(pyenv virtualenv-init -)"
          fi
        fi

        # ── Commented out tools (preserved for future use) ──
        # thefuck: eval $(thefuck --alias)
        # starship: eval "$(starship init zsh)"  # not needed, using Powerlevel10k
        # zoxide: eval "$(zoxide init zsh)"      # modern autojump replacement
      '')
    ];
  };
}
