{
  home-manager = { pkgs, lib, ... }: {
    programs.foot = {
      enable = true;
      settings = {
        main = {
          include = "${pkgs.foot.themes}/share/foot/themes/nord";
          font = "Moralerspace Neon HW:size=11:style=Bold";
        };
        cursor = {
          style = "beam";
          unfocused-style = "none";
          blink = true;
        };
        mouse-bindings = {
          clipboard-paste = "BTN_RIGHT";
          primary-paste = "none";
          select-extend = "none";
        };
      };
    };
    wayland.windowManager.hyprland.settings.bind = [{ _args = [ "SUPER + C" (lib.generators.mkLuaInline "hl.dsp.exec_cmd('foot')") ]; }];
  };
}
