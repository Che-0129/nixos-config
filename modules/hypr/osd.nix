{
  home-manager = { inputs, lib, ... }: {
    imports = [ inputs.hyprosd.homeManagerModules.default ];
    services.hyprosd.enable = true;
    wayland.windowManager.hyprland.settings = {
      bind = [ { _args = [ "SUPER + W" (lib.generators.mkLuaInline "hl.dsp.exec_cmd('hyprosd --clock')") ]; } ];
      layer_rule = [{
        match.namespace = "hyprosd";
        animation = "slide, top";
      }];
    };
  };
}
