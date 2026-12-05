{
  home-manager = { lib, ... }: {
    programs.yazi = {
      enable = true;
      enableFishIntegration = true;
      settings = {
        open.rules = [
          { mime = "video/*"; use = "vlc"; }
          { mime = "audio/*"; use = "vlc"; }
        ];
        opener.vlc = [{
          run = "vlc --one-instance --started-from-file %s";
          orphan = true;
          for = "unix";
        }];
        tasks.image_bound = [0 0];
      };
      theme.icon.prepend_dirs = [{
        name = "Projects";
        text = "󱧼";
        fg = "#00bcd4";
      }];
    };
    wayland.windowManager.hyprland.settings.bind = [{ _args = [ "SUPER + E" (lib.generators.mkLuaInline "hl.dsp.exec_cmd('foot -e yazi')") ]; }];
  };
}
