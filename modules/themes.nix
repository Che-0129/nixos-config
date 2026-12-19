{
  nixos.programs.dconf.enable = true;
  home-manager = { pkgs, ... }: {
    gtk = {
      enable = true;
      colorScheme = "dark";
      font.name = "Noto Sans CJK JP";
      iconTheme = {
        name = "Arc";
        package = pkgs.arc-icon-theme;
      };
      theme = {
        name = "Arc-Dark";
        package = pkgs.arc-theme;
      };
    };
    home.pointerCursor = {
      enable = true;
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
      size = 24;
    };
    qt = {
      enable = true;
      kvantum = {
        enable = true;
        settings.General.theme = "KvArcDark";
      };
      platformTheme.name = "kvantum";
      style.name = "kvantum";
    };
  };
}
