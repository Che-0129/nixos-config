{
  nixos = { pkgs, ... }: {
    programs.fish.enable = true;
    users.users.che.shell = pkgs.fish;
  };
  home-manager.programs.fish = {
    enable = true;
    shellAliases = {
      dl = "cd ~/Downloads";
      dls = "cd ~/Downloads && ls";
      rb = "systemctl reboot";
      sd = "systemctl poweroff";
      less = "bat --theme Nord -p";
      cat = "bat --theme Nord -pp";
      cl = "clear && ls";
    };
      function nh
        systemd-inhibit --what=sleep -- nh $argv
      end
    '';
  };
}
