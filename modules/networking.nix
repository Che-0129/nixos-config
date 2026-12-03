{
  nixos = {
    networking = {
      useDHCP = false;
      wireless.iwd.enable = true;
    };
    systemd.network = {
      enable = true;
      networks."40-wlan" = {
        matchConfig.Name = "wlan0";
        networkConfig = {
          DHCP = "yes";
          IPv6AcceptRA = true;
        };
      };
    };
  };
}
