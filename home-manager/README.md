# dotfiles

Nix Home Manager config for Linux + Mac. One command sets up everything.

## Quick Start

```bash
git clone git@github.com:subanesh-swe/dotfiles.git ~/dotfiles && cd ~/dotfiles
just hm::switch        # Linux (auto-detected)
just hm::switch-mac    # Mac
```

## Commands

Use `just <command>` or run the nix commands directly:

```bash
just hm::switch           # Apply config (Linux)
just hm::switch-mac       # Apply config (Mac)
just hm::build            # Dry run — build to ./result/, no changes
just hm::build-mac        # Dry run (Mac)
just hm::diff             # Diff current vs generated .zshrc/.bashrc
just hm::diff-mac         # Diff (Mac)
just hm::generations      # List all generations
just hm::rollback N       # Rollback to generation N
just hm::news             # Read home-manager news
just hm::gc               # Garbage collect old generations (>30 days)
just hm::fmt              # Format all .nix files
just hm::check            # Validate flake
just hm::update           # Update flake inputs (nixpkgs, home-manager)
just hm::packages         # List installed packages
just hm::path             # Show home-manager profile path
just hm::edit             # Open this repo in $EDITOR
```

Bootstrap (first run, home-manager not yet installed):
```bash
just hm::bootstrap        # Linux
just hm::bootstrap-mac    # Mac
```

Inspect dry run:
```bash
cat result/home-files/.zshrc
cat result/home-files/.bashrc
diff ~/.zshrc result/home-files/.zshrc
```

## Structure

```
flake.nix                  Entry point — auto-detects $USER/$HOME (--impure)
justfile                   Command aliases
hosts/
  linux.nix                Linux host (imports shared + linux modules)
  mac.nix                  Mac host (imports shared + mac modules)
modules/
  shared/                  Both platforms
    zsh.nix                  oh-my-zsh, p10k, NVM, pyenv
    bash.nix                 history, shopts, completion, nix-daemon
    programs.nix             atuin, fzf, autojump, pyenv
    environment.nix          GIT_DISCOVERY, shared PATH
  linux/                   Linux-only
    zsh.nix                  fnm
    bash.nix                 Ubuntu PS1, dircolors, lesspipe, aliases
    environment.nix          LIBVIRT_DEFAULT_URI, SSH_AUTH_SOCK
  mac/                     Mac-only
    zsh.nix                  Homebrew, LLVM, OpenSSL, direnv, custom dev config
    bash.nix                 custom dev config, bash-preexec, atuin, starship
    environment.nix          SSH_AUTH_SOCK, CC/CXX, Postgres, WezTerm
```

## What's Managed

| Tool | By | Notes |
|------|----|-------|
| zsh | apt/brew | System shell, needs `/etc/shells` |
| .zshrc .bashrc .profile | home-manager | Declarative |
| oh-my-zsh, p10k | nix | No git clone needed |
| atuin, fzf, autojump, pyenv | nix | Installed + shell integration |
| zsh-autosuggestions | nix | HM native module |
| zsh-syntax-highlighting | nix | HM native, auto-sourced last |
| nvm | manual | Shell script, not in nixpkgs |
| .devtools.sh (Mac) | manual | Custom dev functions |

## Init Ordering

**Zsh** (priority → what → why):
```
100   nix-daemon + p10k instant prompt    must be first
150   Mac: brew shellenv                  before oh-my-zsh compinit (FPATH)
~500  autosuggestions                     HM internal
~600  oh-my-zsh + plugins                HM internal
~700  fzf                                HM internal
~900  atuin                              HM internal, wins Ctrl+R
~1000 syntax-highlighting                HM internal, must be last plugin
1300  Mac: ghcup, JAVA_HOME              needs brew
1400  p10k config, NVM, pyenv            after oh-my-zsh
1500  Linux: fnm / Mac: OpenSSL+LLVM+direnv+custom
```

**Bash Linux:** completion → fzf → PS1/dircolors → bash-preexec+atuin (HM)
**Bash Mac:** completion → fzf → custom dev config → bash-preexec → atuin → starship (last)

## Adding Config

```nix
# Env var:       home.sessionVariables = { MY_VAR = "value"; };
# PATH:          home.sessionPath = [ "$HOME/.tool/bin" ];
# Nix package:   home.packages = with pkgs; [ ripgrep bat ];
# Zsh init:      programs.zsh.initContent = lib.mkAfter ''eval "$(tool init zsh)"'';
# Bash init:     programs.bash.initExtra = ''eval "$(tool init bash)"'';
# Alias:         programs.zsh.shellAliases = { gs = "git status"; };
```

Edit `modules/shared/*.nix` (both), `modules/linux/*.nix`, or `modules/mac/*.nix`.

## Prerequisites

| What | Linux | Mac |
|------|-------|-----|
| Nix | `sh <(curl -L https://nixos.org/nix/install) --daemon` | same |
| Zsh | `sudo apt install zsh && chsh -s /usr/bin/zsh` | pre-installed |
| Flakes | `experimental-features = nix-command flakes` in `~/.config/nix/nix.conf` | same |

Everything else installed automatically by `just switch`.
