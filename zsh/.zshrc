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

# Copy dotfiles from the Mac to the VM
dotfilessync() {
  local src="/mnt/host/dotfiles"
  local dest="$HOME/dotfiles"

  if ! sudo test -d "$src"; then
    echo "Not found: $src (try mountvm first)"
    return 1
  fi

  mkdir -p "$dest" &&
    sudo cp -rf "$src/." "$dest/" &&
    sudo chown -R "$(id -u):$(id -g)" "$dest" &&
    echo "Synced $src to $dest"
}

# Deploy NixOS configuration
nixsync() {
  local src="$HOME/dotfiles/nixos"
  local dest="/etc/nixos"

  sudo install -m 644 "$src/development.nix" "$dest/development.nix" &&
  sudo install -m 644 "$src/flake.nix" "$dest/flake.nix"
}

# Copy the NixOS config and apply it
nixswitch() {
  nixsync &&
    sudo nixos-rebuild switch --flake /etc/nixos#nixos
}

# Starship
eval "$(starship init zsh)"
