# ════════════════════════════════════════════════════════════════
# Linux Environment
# Session variables and PATH additions specific to Linux.
# ════════════════════════════════════════════════════════════════
{ ... }:
{
  home.sessionVariables = {
    # SSH agent socket (systemd user service)
    # see ~/.config/systemd/user/ssh-agent.service
    SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/ssh-agent.socket";

    # Without sudo, virsh connects to qemu:///session (user-level, no bridge rights)
    # instead of qemu:///system (system-level, full privileges).
    LIBVIRT_DEFAULT_URI = "qemu:///system";
  };

  home.sessionPath = [
    "$HOME/.local/share/fnm" # fnm (Fast Node Manager) — Linux only, Mac uses nvm
  ];
}
