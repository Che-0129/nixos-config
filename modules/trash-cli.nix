{
  home-manager = { pkgs, ... }: {
    home.packages = [ pkgs.trash-cli ];
    programs.fish = {
      shellAliases.rm = "trash-put";
      shellInit = ''
        function sudo
          if test "$argv[1]" = "rm"
            command sudo trash-put $argv[2..-1]
          else
            command sudo $argv
          end
        end
      '';
    };
  };
}
