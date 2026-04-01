# ════════════════════════════════════════════════════════════════
# Linux Bash Configuration
# Ubuntu default bashrc logic: PS1 prompt, dircolors, lesspipe,
# debian_chroot, bash-preexec, aliases.
# ════════════════════════════════════════════════════════════════
{ ... }:
{
  programs.bash = {
    # ── Linux aliases ──
    shellAliases = {
      ll = "ls -alF";
      la = "ls -A";
      l = "ls -CF";
      grep = "grep --color=auto";
      fgrep = "fgrep --color=auto";
      egrep = "egrep --color=auto";
      # Alert for long running commands. Use: sleep 10; alert
      alert = ''notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e 's/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//')"'';
    };

    # ── Ubuntu default bashrc logic ──
    # PS1 prompt, dircolors, lesspipe, debian_chroot, etc.
    # home-manager doesn't generate these — must be in initExtra.
    initExtra = ''
      # ── lesspipe ──
      # make less more friendly for non-text input files, see lesspipe(1)
      [ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

      # ── debian_chroot detection ──
      # set variable identifying the chroot you work in (used in the prompt below)
      if [ -z "''${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
          debian_chroot=$(cat /etc/debian_chroot)
      fi

      # ── Color prompt setup ──
      case "$TERM" in
          xterm-color|*-256color) color_prompt=yes;;
      esac

      #force_color_prompt=yes
      if [ -n "$force_color_prompt" ]; then
          if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
              color_prompt=yes
          else
              color_prompt=
          fi
      fi

      if [ "$color_prompt" = yes ]; then
          PS1="''${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ "
      else
          PS1="''${debian_chroot:+($debian_chroot)}\u@\h:\w\$ "
      fi
      unset color_prompt force_color_prompt

      # ── Xterm title ──
      case "$TERM" in
      xterm*|rxvt*)
          PS1="\[\e]0;''${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
          ;;
      *)
          ;;
      esac

      # ── dircolors + ls color ──
      if [ -x /usr/bin/dircolors ]; then
          test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
          alias ls='ls --color=auto'
          #alias dir='dir --color=auto'
          #alias vdir='vdir --color=auto'
      fi

      #export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

      # ── External alias file ──
      if [ -f ~/.bash_aliases ]; then
          . ~/.bash_aliases
      fi

      # ── bash-preexec ──
      # Not sourced here — HM's atuin module loads nix-managed bash-preexec
      # automatically AFTER initExtra (correct ordering: bash-preexec → atuin).
      # The manual ~/.bash-preexec.sh file is no longer needed.
    '';
  };
}
