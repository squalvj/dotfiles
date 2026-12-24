# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH
# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS

# Mount UTM shared directory
mountvm() {
  local dest="/mnt/host"

  sudo mkdir -p "$dest"

  if mountpoint -q "$dest"; then
    echo "Already mounted at $dest"
    return 0
  fi

  sudo mount -t 9p \
    -o trans=virtio,version=9p2000.L,ro \
    share "$dest" &&
    echo "Mounted at $dest"
}

# Unmount UTM shared directory
unmountvm() {
  sudo umount /mnt/host
}

# Deploy NixOS configuration
nixsync() {
  local src="$HOME/dotfiles/nixos"
  local dest="/etc/nixos"

  sudo install -m 644 "$src/development.nix" "$dest/development.nix" &&
  sudo install -m 644 "$src/flake.nix" "$dest/flake.nix"
}

# Starship
eval "$(starship init zsh)"
