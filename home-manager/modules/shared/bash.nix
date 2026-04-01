# ════════════════════════════════════════════════════════════════
# Shared Bash Configuration (Linux + Mac)
# History, shell options, completion — identical on both platforms.
# Platform-specific init (PS1, aliases, etc.) is in linux/bash.nix
# and mac/bash.nix.
# ════════════════════════════════════════════════════════════════
{ ... }:
{
  programs.bash = {
    enable = true;

    # Ensure nix is in PATH before anything else (needed for root and fresh shells)
    bashrcExtra = ''
      if [ -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
        . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
      fi
    '';

    historySize = 1000;     # HISTSIZE
    historyFileSize = 2000; # HISTFILESIZE
    historyControl = [ "ignoreboth" ];

    shellOptions = [
      "histappend"    # append to history, don't overwrite
      "checkwinsize"  # update LINES and COLUMNS after each command
      # "globstar"    # "**" matches all files and zero or more subdirectories
    ];

    enableCompletion = true;
  };
}
