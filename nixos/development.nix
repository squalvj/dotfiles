
{ pkgs, ... }:

{
  # Shell
  programs.zsh.enable = true;
  users.users.squalvj.shell = pkgs.zsh;

  # Development applications
  environment.systemPackages = with pkgs; [
    # Editors
    neovim
    tree-sitter
    git

    # Shell tools
    zsh
    starship
    tmux

    # CLI utilities
    ripgrep
    fd
    fzf
    jq
    curl
    wget
    unzip
    zip
    tree
    htop
    btop

    # JavaScript / TypeScript
    nodejs_24
    corepack
    bun

    # Rust
    rustc
    cargo
    rustfmt
    clippy
    rust-analyzer

    # Build dependencies
    gcc
    gnumake
    pkg-config
    cmake

    # Networking and debugging
    dnsutils
    iproute2
    lsof
    strace

    # App
    ghostty
    lazygit
    claude-code
  ];

  # Docker Engine running directly on Linux
  virtualisation.docker = {
  enable = false;
  rootless = {
    enable = true;
    setSocketVariable = true;
  };
};

  # OpenSSH server
  services.openssh.enable = true;

  # Useful developer utilities
  programs.git.enable = true;
  environment.sessionVariables.XDG_DATA_DIRS = [
    "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
    "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
  ];
  fileSystems."/mnt/host" = {
    device = "share";
    fsType = "9p";

    options = [
      "trans=virtio"
        "version=9p2000.L"
        "nofail"
        "x-systemd.automount"
    ];
  };

  # Clipboard things
  services.spice-vdagentd.enable = true;
  
  # Flake configuration
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  
  # Compatibility with conventional Linux binaries
  programs.nix-ld.enable = true;
}



