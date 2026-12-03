{ lib, ... }:
let
  modules = map import (lib.filter
    (p: lib.hasSuffix ".nix" (toString p))
    (lib.filesystem.listFilesRecursive ./modules)
  );
in
{
  imports = [
    ./hardware-configuration.nix
  ] ++ map (m: m.nixos or {}) modules;
  home-manager = {
    backupFileExtension = "hm-backup";
    useGlobalPkgs = true;
    useUserPackages = true;
    users.che = {
      imports = map (m: m.home-manager or {}) modules;
      home.stateVersion = "26.11";
    };
  };
  documentation.nixos.enable = false;
  system.stateVersion = "26.11";
}
