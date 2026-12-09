{
  home-manager = { pkgs, ... }: {
    i18n.inputMethod.fcitx5 = {
      addons = [ pkgs.fcitx5-skk ];
      settings = {
        addons.skk.globalSection = {
          EggLikeNewLine = true;
          InitialInputMode = "Hiragana";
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
            DefaultIM = "skk";
          };
          "Groups/0/Items/0" = {
            Name = "keyboard-jp";
            Layout = "";
          };
          "Groups/0/Items/1" = {
            Name = "skk";
            Layout = "";
          };
          GroupOrder."0" = "Default";
        };
      };
    };
    xdg.dataFile."fcitx5/skk/dictionary_list".text = ''
      type=file,file=${pkgs.skkDictionaries.l}/share/skk/SKK-JISYO.L,mode=readonly
      type=file,file=$FCITX_CONFIG_DIR/skk/user.dict,mode=readwrite
    '';
  };
  nixos.nixpkgs.overlays = [
    (final: prev: {
      libskk = prev.libskk.overrideAttrs (old: {
        patches = (old.patches or []) ++ [
          (final.writeText "libskk.patch" ''
            diff --git a/libskk/state.vala b/libskk/state.vala
            --- a/libskk/state.vala
            +++ b/libskk/state.vala
            @@ -519,9 +519,12 @@ namespace Skk {
                                state.rom_kana_converter.can_consume (key.code))) {
                             foreach (var entry in input_mode_commands) {
                                 if (entry.key == command) {
                                     state.rom_kana_converter.output_nn_if_any ();
            -                        state.input_mode = entry.value;
            +                        if (0x20 <= key.code && key.code < 0x7F) {
            +                            state.output.append_c ((char) key.code);
            +                            state.rom_kana_converter.output = "";
            +                        }
                                     return true;
                                 }
                             }
                         }
          '')
        ];
      });
    })
  ];
}
