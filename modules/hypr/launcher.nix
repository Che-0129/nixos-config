{
  home-manager = { lib, ... }: {
    services.hyprlauncher = {
      enable = true;
      settings = {
        general.show_apps_on_open = true;
        ui.window_size = "600 400";
      };
    };
    wayland.windowManager.hyprland.settings.bind = [{ _args = [ "SUPER + space" (lib.generators.mkLuaInline "hl.dsp.exec_cmd('hyprlauncher')") ]; }];
    xdg.desktopEntries = {
      "nvim" = {
        name = "Neovim";
        noDisplay = true;
      };
      "yazi" = {
        name = "Yazi File Manager";
        noDisplay = true;
      };
    };
  };
}
