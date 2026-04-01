# dotfiles

Declarative system configs managed via Nix, organized by tool.

## Modules

| Directory | What | Docs |
|-----------|------|------|
| [home-manager/](home-manager/) | Shell configs (zsh, bash, oh-my-zsh, p10k, atuin, fzf, pyenv) | [README](home-manager/README.md) |

## Quick Start

```bash
git clone git@github.com:subanesh-swe/dotfiles.git ~/dotfiles
cd ~/dotfiles
just hm::bootstrap       # Linux (first run)
just hm::bootstrap-mac   # Mac (first run)
```

After first run: `just hm::switch` (Linux) or `just hm::switch-mac` (Mac)

List all commands: `just --list --list-submodules`

Requires: [Nix](https://nixos.org/download/), [zsh](https://www.zsh.org/) (via apt/brew), [just](https://github.com/casey/just).
