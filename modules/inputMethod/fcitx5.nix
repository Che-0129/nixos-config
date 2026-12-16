{
  home-manager = { inputs, pkgs, ... }: {
    i18n.inputMethod = {
      enable = true;
      fcitx5 = {
        addons = [ (inputs.fcitx5-arc-dark-theme.lib.mkPackage pkgs) ];
        settings = {
          addons.classicui.globalSection = {
            Font = "Noto Sans CJK JP 10";
            MenuFont = "Noto Sans CJK JP 10";
            TrayFont = "Noto Sans CJK JP Bold 10";
            Theme = "Arc-Dark";
          };
          globalOptions = {
            "Hotkey/ActivateKeys" = {
              "0" = "Hangul";
              "1" = "Henkan";
            };
            "Hotkey/DeactivateKeys" = {
              "0" = "Hangul_Hanja";
              "1" = "Muhenkan";
            };
            Hotkey.TriggerKeys = "";
          };
          inputMethod = {
            "Groups/0" = {
              Name = "Default";
              "Default Layout" = "jp";
            };
            "Groups/0/Items/0" = {
              Name = "keyboard-jp";
              Layout = "";
            };
            "Groups/0/Items/1".Layout =  "";
            GroupOrder."0" = "Default";
          };
        };
        waylandFrontend = true;
      };
      type = "fcitx5";
    };
  };
}
