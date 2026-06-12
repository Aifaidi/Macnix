{ config, pkgs, ... }:

{
  # ─────────────────────────────────────────────
  # CLI utilities
  # ─────────────────────────────────────────────
  home.packages = with pkgs; [
    # Font
    nerd-fonts.jetbrains-mono

    # CLI
    bat
    eza
    fd
    ripgrep
    fzf
    jq
    yq
    htop
    tldr
    wget
    curl
    tree
    git
    gh
    lazygit
    tmux

    # Network & API diagnostics
    bind.dnsutils
    curlie
    httpie
  ];

  # ─────────────────────────────────────────────
  # Bat — Tokyo Night
  # ─────────────────────────────────────────────
  programs.bat = {
    enable = true;
    config = {
      theme = "TwoDark";
      italic-text = "always";
    };
  };

  # ─────────────────────────────────────────────
  # fzf
  # ─────────────────────────────────────────────
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  # ─────────────────────────────────────────────
  # Htop
  # ─────────────────────────────────────────────
  programs.htop.enable = true;
}
