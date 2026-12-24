# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH


# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

plugins=(git)

source $ZSH/oh-my-zsh.sh

eval "$(starship init zsh)"
source /Users/squalvj/.zsh/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh

source $HOME/.zsh/completion.zsh

# Initialize the completion system
autoload -Uz compinit

# Cache completion if nothing changed - faster startup time
typeset -i updated_at=$(date +'%j' -r ~/.zcompdump 2>/dev/null || stat -f '%Sm' -t '%j' ~/.zcompdump 2>/dev/null)
if [ $(date +'%j') != $updated_at ]; then
  compinit -i
else
  compinit -C -i
fi

source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source /Users/squalvj/.zsh/history.zsh

export VOLTA_HOME="$HOME/.volta"
export PATH="$VOLTA_HOME/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/squalvj/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# Mount shared macOS directory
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

# Unmount shared macOS directory
unmountvm() {
  sudo umount /mnt/host
}
