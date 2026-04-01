# ════════════════════════════════════════════════════════════════
# Mac Bash Configuration
#
# Ordering in generated .bashrc:
#   HM internal:     interactive guard, history, shopts, aliases
#   HM internal:     bash-completion
#   HM internal:     fzf (Ctrl+T, Alt+C; Ctrl+R overridden by atuin below)
#   initExtra:       custom dev config, Cabal, bash-preexec, atuin, direnv, starship
#
# Why we manage atuin manually here (not via HM's programs.atuin):
#   On Mac, the original .bashrc order was: atuin → starship
#   Research confirms the correct ordering:
#     1. bash-preexec (hooks provider — "must be last import" per docs)
#     2. atuin init (consumes bash-preexec hooks, wins Ctrl+R over fzf)
#     3. direnv hook (needs to be after prompt-manipulating extensions)
#     4. starship init (MUST be last — overwrites PS1, detects bash-preexec)
#
#   HM's atuin module puts bash-preexec+atuin AFTER initExtra, which means
#   starship (in initExtra) would run BEFORE bash-preexec, causing it to
#   set a raw DEBUG trap that bash-preexec then overwrites → breaks starship
#   command timing. So we disable HM's atuin bash integration and handle it.
#
# Sources:
#   - bash-preexec README: "must be the last thing imported"
#   - Starship Advanced docs: "trap DEBUG before initializing Starship"
#   - direnv docs: "must appear after rvm, git-prompt and other prompt extensions"
# ════════════════════════════════════════════════════════════════
{ lib, ... }:
{
  # Disable HM's atuin bash integration — we handle ordering manually below.
  # (HM's atuin zsh integration is fine since zsh uses different hooks.)
  programs.atuin.enableBashIntegration = lib.mkForce false;

  programs.bash.initExtra = ''
    # ── .devtools.sh (custom dev functions) ──
    [ -f ~/.devtools.sh ] && source ~/.devtools.sh

    # ── Cabal (Haskell packages) ──
    export PATH="$HOME/.cabal/bin:$PATH"

    # ── bash-preexec (hook provider — must be before atuin + starship) ──
    # Both atuin and starship detect bash-preexec and use its hooks
    # instead of raw PROMPT_COMMAND/DEBUG manipulation.
    [[ -f ~/.bash-preexec.sh ]] && source ~/.bash-preexec.sh

    # ── atuin (after bash-preexec, after fzf → atuin wins Ctrl+R) ──
    eval "$(atuin init bash)"

    # ── direnv (after prompt-manipulating extensions) ──
    # eval "$(direnv hook bash)"

    # ── starship prompt (MUST be last — overwrites PS1, detects bash-preexec) ──
    # Customize with: nano ~/.config/starship.toml
    eval "$(starship init bash)"
  '';
}
