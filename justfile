# dotfiles — declarative system configs
# Usage: just <module>::<command>
#   just hm::switch       — apply home-manager config (Linux)
#   just hm::build        — dry run
#   just hm::deploy HOST  — deploy to remote

default:
    @just --list --list-submodules

# Home Manager module
mod hm 'home-manager/mod.just'
