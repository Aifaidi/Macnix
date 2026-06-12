{ config, pkgs, ... }:

{
  imports = [
    ./modules/shell.nix
    ./modules/git.nix
    ./modules/devops.nix
    ./modules/cli.nix
  ];

  # ─────────────────────────────────────────────
  # User
  # ─────────────────────────────────────────────
  home.username = "aimen";
  home.homeDirectory = "/Users/aimen";
  home.stateVersion = "25.11";
  home.enableNixpkgsReleaseCheck = false;

  nixpkgs.config.allowUnfree = true;

  # ─────────────────────────────────────────────
  # iTerm2 — profil Tokyo Anime (Dynamic Profiles)
  # ─────────────────────────────────────────────
  home.file."Library/Application Support/iTerm2/DynamicProfiles/tokyo-anime.json".source = ./config/iterm2/profile.json;

  # ─────────────────────────────────────────────
  # Kubeswitch — Configuration du chercheur de contextes
  # ─────────────────────────────────────────────
  home.file.".kube/switch-config.yaml".text = ''
    kind: SwitchConfig
    version: v1alpha1
    refreshIndexAfter: 1h
    kubeconfigStores:
      - kind: filesystem
        id: local-kubeconfigs
        kubeconfigName: "*.kubeconfig"
        paths:
          - "~/.kube/config/"
          - "~/.kube/configs/"
  '';

  # Laisser Home Manager gérer lui-même
  programs.home-manager.enable = true;
}
