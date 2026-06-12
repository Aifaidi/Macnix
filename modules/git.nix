{ config, pkgs, ... }:

{
  # ─────────────────────────────────────────────
  # Git
  # ─────────────────────────────────────────────
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "aimen";
        email = "aimenfaidi28@gmail.com";
      };
      init.defaultBranch = "main";
      pull.rebase = true;
      core.editor = "nvim";
    };
  };

  # ─────────────────────────────────────────────
  # Delta — diff viewer Tokyo Night
  # ─────────────────────────────────────────────
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      syntax-theme = "TwoDark";
      line-numbers = true;
      side-by-side = true;
    };
  };
}
