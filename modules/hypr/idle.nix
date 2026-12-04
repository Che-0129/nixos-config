{
  home-manager = { pkgs, ... }: {
    services.hypridle = {
      enable = true;
      settings = {
        general = {
          lock_cmd = "pidof hyprlock || hyprlock";
          before_sleep_cmd = "${pkgs.playerctl}/bin/playerctl pause ; loginctl lock-session";
          after_sleep_cmd = "hyprctl dispatch dpms on";
          unlock_cmd = "hyprctl dispatch focuswindow activewindow";
        };
        listener = [
          {
            timeout = 530;
            on-timeout = "${pkgs.brightnessctl}/bin/brightnessctl -s set 10";
            on-resume = "${pkgs.brightnessctl}/bin/brightnessctl -r";
          }
          {
            timeout = 600;
            on-timeout = "loginctl lock-session";
          }
          {
            timeout = 630;
            on-timeout = "hyprctl dispatch dpms off";
            on-resume = "hyprctl dispatch dpms on";
          }
          {
            timeout = 720;
            on-timeout = "systemctl suspend";
          }
        ];
      };
    };
  };
}
