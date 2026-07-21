# Home Manager — shell configs (zsh, bash, p10k, atuin, fzf, pyenv)
# Usage: just hm::<command>

# ── Apply ──

# First-time apply — uses nix run (no HM needed), backs up existing files
bootstrap:
    nix run home-manager -- switch --flake .#linux --impure -b backup

# First-time apply (Mac)
bootstrap-mac:
    nix run home-manager -- switch --flake .#mac --impure -b backup

# Apply config (after bootstrap — HM is on PATH)
switch:
    home-manager switch --flake .#linux --impure

# Apply config (Mac)
switch-mac:
    home-manager switch --flake .#mac --impure

# Apply config with backup (overwrites backed up as .backup)
switch-backup:
    home-manager switch --flake .#linux --impure -b backup

# Apply config with backup (Mac)
switch-backup-mac:
    home-manager switch --flake .#mac --impure -b backup

# ── Build / Dry Run ──

# Build without applying (output in ./result/)
build:
    nix run home-manager -- build --flake .#linux --impure

# Build without applying (Mac)
build-mac:
    nix run home-manager -- build --flake .#mac --impure

# ── Inspect ──

# Diff current .zshrc/.bashrc vs generated (run build first)
diff:
    @echo "=== .zshrc ===" && diff ~/.zshrc result/home-files/.zshrc || true
    @echo "=== .bashrc ===" && diff ~/.bashrc result/home-files/.bashrc || true

# Show generated .zshrc
show-zshrc:
    @cat result/home-files/.zshrc

# Show generated .bashrc
show-bashrc:
    @cat result/home-files/.bashrc

# Show generated .zshenv (session vars, PATH)
show-zshenv:
    @cat result/home-files/.zshenv

# List installed packages
packages:
    home-manager packages

# Show home-manager profile path
path:
    home-manager path

# ── Generations ──

# List all generations
generations:
    home-manager generations

# Rollback to a specific generation number
rollback n:
    home-manager generations | grep "id {{n}} " | awk '{print $NF}' | xargs -I{} {}/activate

# Remove generations older than 30 days
gc:
    home-manager expire-generations "-30 days"
    nix-collect-garbage

# ── Maintenance ──

# Read home-manager news
news:
    home-manager news

# Update flake inputs (nixpkgs, home-manager)
update:
    nix flake update

# Validate flake
check:
    nix flake check --impure

# Format nix files
fmt:
    find . -name '*.nix' -exec nixfmt {} +

# Open repo in $EDITOR
edit:
    $EDITOR .

# ── Remote ──

# Sync to a remote host and switch
deploy host:
    rsync -avz --exclude='result' --exclude='.git' ./ {{host}}:~/dotfiles/
    ssh {{host}} "cd ~/dotfiles && git init && git add -A && /nix/var/nix/profiles/default/bin/nix run home-manager -- switch --flake .#linux --impure -b backup"

# Sync to a remote host (build only, no switch)
deploy-build host:
    rsync -avz --exclude='result' --exclude='.git' ./ {{host}}:~/dotfiles/
    ssh {{host}} "cd ~/dotfiles && git init && git add -A && /nix/var/nix/profiles/default/bin/nix run home-manager -- build --flake .#linux --impure"
