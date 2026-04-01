# dotfiles

Declarative system configs managed via Nix, organized by tool.

## Modules

| Directory | What | Docs |
|-----------|------|------|
| [home-manager/](home-manager/) | Shell configs (zsh, bash, oh-my-zsh, p10k, atuin, fzf, pyenv) | [README](home-manager/README.md) |

## Quick Start

```bash
git clone <repo-url> ~/dotfiles
cd ~/dotfiles/home-manager
just switch       # Linux
just switch-mac   # Mac
```

Requires: [Nix](https://nixos.org/download/) + [zsh](https://www.zsh.org/) (via apt/brew).
