{
  home-manager = { lib, ... }: {
    services.cliphist = {
      enable = true;
      allowImages = false;
    };
    wayland.windowManager.hyprland.settings.bind = [{ _args = [ "SUPER + V" (lib.generators.mkLuaInline "hl.dsp.exec_cmd('cliphist list | hyprlauncher -m | cliphist decode | wl-copy')") ]; }];
  };
}
