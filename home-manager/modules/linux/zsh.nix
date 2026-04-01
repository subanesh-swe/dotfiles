# ════════════════════════════════════════════════════════════════
# Linux Zsh Configuration
# fnm, Nix daemon init (commented), and other Linux-only zsh setup.
# ════════════════════════════════════════════════════════════════
{ lib, ... }:
{
  programs.zsh.initContent = lib.mkAfter ''
    # ══════════════════════════════════════════════════════════
    # Linux-only zsh init
    # ══════════════════════════════════════════════════════════

    # ── fnm (Fast Node Manager) ──
    # Mac uses nvm only; Linux has both nvm and fnm.
    # Note: original .zshrc had a DUPLICATE fnm block — consolidated here.
    FNM_PATH="$HOME/.local/share/fnm"
    if [ -d "$FNM_PATH" ]; then
      export PATH="$FNM_PATH:$PATH"
      eval "$(fnm env --shell zsh)"
    fi

    # ── Commented out: direnv (available for future use) ──
    # eval "$(direnv hook zsh)"

    # ── Commented out: Nix daemon init ──
    # if [ -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
    #   . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
    # fi
  '';
}
