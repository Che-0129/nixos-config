{
  home-manager = { inputs, pkgs, ... }: {
    i18n.inputMethod = {
      enable = true;
      fcitx5 = {
        addons = [ (inputs.fcitx5-arc-dark-theme.lib.mkPackage pkgs) ];
        settings.addons.classicui.globalSection = {
          Font = "Noto Sans CJK JP 10";
          MenuFont = "Noto Sans CJK JP 10";
          TrayFont = "Noto Sans CJK JP Bold 10";
          Theme = "Arc-Dark";
        };
        waylandFrontend = true;
      };
      type = "fcitx5";
    };
  };
}
