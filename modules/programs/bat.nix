{
  home-manager.programs = {
    bat = {
      enable = true;
      config.theme = "Nord";
    };
    fish.shellAliases = {
      cat = "bat -pp";
      less = "bat -p";
    };
  };
}
