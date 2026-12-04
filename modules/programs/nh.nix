{
  nixos.programs.nh = {
    enable = true;
    clean = {
      enable = true;
      dates = "daily";
      extraArgs = "--keep 3";
    };
    flake = "/home/che/.nixos-config";
  };
  home-manager.programs.fish.shellInit = ''
    function nh
      systemd-inhibit --what=sleep -- nh $argv
    end
  '';
}
