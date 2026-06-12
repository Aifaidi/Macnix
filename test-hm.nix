let
  pkgs = import <nixpkgs> {};
  hm = import <home-manager/modules> {
    pkgs = pkgs;
    configuration = {
      home.stateVersion = "25.11";
      home.username = "aimen";
      home.homeDirectory = "/Users/aimen";
    };
  };
in hm.activationPackage
