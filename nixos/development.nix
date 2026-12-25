{ pkgs, ... }:

{
  # Nix configuration
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
  };

  # Delete old system versions every week
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # Shell
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

    ohMyZsh = {
      enable = true;
      plugins = [ "git" ];
      theme = "";
    };
  };

  users.users.squalvj.shell = pkgs.zsh;

  # Git
  programs.git.enable = true;

  # Disable graphical authentication popup
  programs.ssh.enableAskPassword = false;

  # Development applications
  environment.systemPackages = with pkgs; [
    # Editors
    neovim
    tree-sitter

    # Shell tools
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

    # Applications
    ghostty
    lazygit
    claude-code
    google-chrome
  ];

  # Nerd Fonts
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # Rootless Docker
  virtualisation.docker = {
    enable = false;

    rootless = {
      enable = true;
      setSocketVariable = true;
    };
  };

  # Cleanup docker every week
  systemd.user.services.docker-prune = {
    description = "Clean unused Docker data";
    after = [ "docker.service" ];
    environment.DOCKER_HOST = "unix://%t/docker.sock";
    serviceConfig.Type = "oneshot";
    script = ''
      ${pkgs.docker}/bin/docker system prune -af --filter "until=168h"
      '';
  };

  systemd.user.timers.docker-prune = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "weekly";
      Persistent = true;
    };
  };

  # OpenSSH server
  services.openssh.enable = true;

  # GTK compatibility
  environment.sessionVariables.XDG_DATA_DIRS = [
    "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
    "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
  ];

  # UTM shared directory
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

  # UTM clipboard integration
  services.spice-vdagentd.enable = true;

  # Compatibility with conventional Linux binaries
  programs.nix-ld.enable = true;
}
