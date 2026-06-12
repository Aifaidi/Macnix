{ config, pkgs, ... }:

{
  # ─────────────────────────────────────────────
  # Zsh
  # ─────────────────────────────────────────────
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    historySubstringSearch.enable = true;

    history = {
      size = 50000;
      save = 50000;
      ignoreDups = true;
      share = true;
    };

    shellAliases = {
      # Navigation
      ".."  = "cd ..";
      "..." = "cd ../..";
      ls    = "eza --icons";
      ll    = "eza -la --icons --git";
      lt    = "eza --tree --icons -L 2";
      cat   = "bat";

      # Kubernetes
      k     = "kubectl";
      kgp   = "kubectl get pods";
      kgs   = "kubectl get svc";
      kgn   = "kubectl get nodes";
      kd    = "kubectl describe";
      kl    = "kubectl logs -f";
      kctx  = "kubectx";
      kns   = "kubens";
      kc    = "kubecolor";

      # Helm
      h     = "helm";
      hls   = "helm list";
      hup   = "helm upgrade --install";

      # Docker
      d     = "docker";
      dc    = "docker-compose";
      dps   = "docker ps";
      dim   = "docker images";

      # Git
      g     = "git";
      gs    = "git status";
      ga    = "git add .";
      gc    = "git commit -m";
      gp    = "git push";
      gl    = "git log --oneline --graph --decorate";
      gco   = "git checkout";

      # Misc
      hm    = "home-manager";
      hms   = "home-manager switch";
    };

    initContent = ''
      # Tokyo Night terminal
      export TERM=xterm-256color

      # kubectl autocompletion
      source <(kubectl completion zsh)
      compdef kubecolor=kubectl

      # helm autocompletion
      source <(helm completion zsh)

      # fzf Tokyo Night theme
      export FZF_DEFAULT_OPTS="
        --color=fg:#c0caf5,bg:#1a1b26,hl:#bb9af7
        --color=fg+:#c0caf5,bg+:#1a1b26,hl+:#7dcfff
        --color=info:#7aa2f7,prompt:#7dcfff,pointer:#7dcfff
        --color=marker:#9ece6a,spinner:#9ece6a,header:#9ece6a
        --layout=reverse --border --height 60%
      "
      export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'

      # Kubecolor
      command_exists() { command -v "$1" &> /dev/null; }
      if command_exists kubecolor; then
        alias kubectl="kubecolor"
      fi

      # Path
      export PATH="$HOME/.nix-profile/bin:$PATH"
      export PATH="/run/current-system/sw/bin:$PATH"

      # Kubeswitch shell integration
      if command_exists switcher; then
        source <(switcher init zsh)
        source <(switch completion zsh)
      fi
    '';
  };

  # ─────────────────────────────────────────────
  # Starship — Tokyo Night prompt
  # ─────────────────────────────────────────────
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      format = ''
        [╭─](bold #565f89)$os$username$hostname$directory$git_branch$git_status$kubernetes$docker_context
        [╰─](bold #565f89)$character'';

      add_newline = true;

      os = {
        disabled = false;
        style = "bold #7dcfff";
      };

      username = {
        show_always = true;
        style_user = "bold #7aa2f7";
        style_root = "bold #f7768e";
        format = "[$user]($style) ";
      };

      hostname = {
        ssh_only = false;
        style = "bold #9ece6a";
        format = "[@$hostname]($style) ";
      };

      directory = {
        style = "bold #7dcfff";
        truncation_length = 4;
        truncate_to_repo = false;
        format = "[$path]($style)[$read_only]($read_only_style) ";
      };

      git_branch = {
        symbol = " ";
        style = "bold #bb9af7";
        format = "[$symbol$branch]($style) ";
      };

      git_status = {
        style = "bold #f7768e";
        format = "([$all_status$ahead_behind]($style)) ";
      };

      kubernetes = {
        disabled = false;
        style = "bold #e0af68";
        symbol = "󱃾 ";
        format = "[$symbol$context( \\($namespace\\))]($style) ";
        contexts = [
          {
            context_pattern = ".*prod.*";
            style = "bold #f7768e";
            symbol = "󱃾 ";
          }
        ];
      };

      docker_context = {
        symbol = " ";
        style = "bold #7aa2f7";
        format = "[$symbol$context]($style) ";
      };

      character = {
        success_symbol = "[❯](bold #9ece6a)";
        error_symbol = "[❯](bold #f7768e)";
      };

      cmd_duration = {
        min_time = 2000;
        style = "bold #e0af68";
        format = "[󰔛 $duration]($style) ";
      };
    };
  };

  # ─────────────────────────────────────────────
  # Atuin — historique shell avancé
  # ─────────────────────────────────────────────
  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
    flags = [ "--disable-up-arrow" ];
    settings = {
      style = "compact";
      inline_height = 20;
    };
  };

  # ─────────────────────────────────────────────
  # Zoxide — cd intelligent
  # ─────────────────────────────────────────────
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  # ─────────────────────────────────────────────
  # Direnv — variables d'env par projet
  # ─────────────────────────────────────────────
  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };
}
