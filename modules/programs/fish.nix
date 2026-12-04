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
      cl = "clear && ls";
    };
  };
}
