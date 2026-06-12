{ config, pkgs, ... }:

{
  # ─────────────────────────────────────────────
  # DevOps tools
  # ─────────────────────────────────────────────
  home.packages = with pkgs; [
    # Kubernetes & GitOps
    kubectl
    k9s
    kubernetes-helm
    kustomize
    kind
    clusterctl
    kubectx
    kubecolor
    kubeswitch
    stern
    fluxcd
    argocd
    velero
    k3d

    # Containers
    colima
    docker
    docker-compose

    # Infrastructure & Cloud
    terraform
    opentofu
    ansible
    awscli2
    google-cloud-sdk
    vault-bin

    # Dev, SRE & Security
    go
    devenv
    gemini-cli
    opencode
    trivy
    k6
  ];
}
