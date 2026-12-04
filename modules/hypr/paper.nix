{
  home-manager = { pkgs, ... }: {
    services.hyprpaper = {
      enable = true;
      settings = {
        splash = false;
        wallpaper = [{
          monitor = "";
          path = "${pkgs.nixos-artwork.wallpapers.simple-blue}/share/backgrounds/nixos/nix-wallpaper-simple-blue.png";
        }];
      };
    };
    wayland.windowManager.hyprland.settings.layer_rule = [{
      match.namespace = "hyprpaper";
      animation = "fade";
    }];
  };
}
