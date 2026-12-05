{
  home-manager = { pkgs, ... }: {
    i18n.inputMethod.fcitx5 = {
      addons = [ pkgs.fcitx5-skk ];
      settings = {
        addons.skk.globalSection = {
          EggLikeNewLine = true;
          InitialInputMode = "Latin";
          Rule = "Custom";
        };
        globalOptions.Behavior.ActiveByDefault = true;
        inputMethod = {
          "Groups/0" = {
            Name = "Default";
            "Default Layout" = "jp";
            DefaultIM = "skk";
          };
          "Groups/0/Items/0".Name = "skk";
          GroupOrder."0" = "Default";
        };
      };
    };
    xdg.dataFile."fcitx5/skk/dictionary_list".text = ''
        type=file,file=${pkgs.skkDictionaries.l}/share/skk/SKK-JISYO.L,mode=readonly
        type=file,file=$FCITX_CONFIG_DIR/skk/user.dict,mode=readwrite
    '';
  };
}
