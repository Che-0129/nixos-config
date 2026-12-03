{
  home-manager.programs.git = {
    enable = true;
    settings.core.sshCommand = "ssh -o IPQoS=none";
  };
}
