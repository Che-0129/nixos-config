{
  home-manager = { pkgs, lib, ... }: {
    programs.firefox = {
      enable = true;
      languagePacks = [ "ja" ];
      package = import ./firefox-translate-ctx.nix { inherit pkgs; };
      policies = {
        ExtensionSettings = {
          "arc-dark-theme@afnankhan" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/arc-dark-theme-we/latest.xpi";
            installation_mode = "normal_installed";
          };
          "enhancerforyoutube@maximerf.addons.mozilla.org" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/enhancer-for-youtube/latest.xpi";
            installation_mode = "normal_installed";
          };
          "uBlock0@raymondhill.net" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
            installation_mode = "normal_installed";
            private_browsing = true;
          };
          "x-dim-mode@juanbuis.com" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/x-dim-mode/latest.xpi";
            installation_mode = "normal_installed";
          };
        };
        RequestedLocales = [ "ja" ];
      };
      profiles.che = {
        isDefault = true;
        search = {
          default = "ddg";
          force = true;
          engines = {
            bing.metaData.hidden = true;
            duckduckgo.metaData.hidden = true;
            perplexity.metaData.hidden = true;
            rakuten.metaData.hidden = true;
            wikipedia-ja.metaData.hidden = true;
            yahoo-jp.metaData.hidden = true;
            yahoo-jp-auctions.metaData.hidden = true;
          };
        };
        settings = {
          "browser.ai.control.sidebarChatbot" = "blocked";
          "browser.newtabpage.activity-stream.nova.enabled" = false;
          "browser.newtabpage.activity-stream.showSponsored" = false;
          "browser.nova.enabled" = false;
          "browser.tabs.closeWindowWithLastTab" = false;
          "browser.tabs.groups.enabled" = false;
          "browser.tabs.splitView.enabled" = false;
          "browser.toolbars.bookmarks.visibility" = "never";
          "browser.uiCustomization.navBarWhenVerticalTabs" = [ "urlbar-container" "downloads-button" ];
          "browser.urlbar.suggest" = false;
          "browser.urlbar.trimURLs" = false;
          "browser.quitShortcut.disabled" = true;
          "devtools.toolbox.host" = "right";
          "font.name.sans-serif.ja" = "Noto Sans CJK JP";
          "intl.locale.requested" = "ja";
          "middlemouse.paste" = false;
          "sidebar.main.tools" = null;
          "sidebar.verticalTabs" = true;
          "sidebar.visibility" = "never";
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
          "ui.key.menuAccessKeyFocuses" = false;
        };
        userChrome = ''
          .buttons-wrapper {
            height: 0 !important;
            min-height: 0 !important;
          }
          #back-button,
          #eme-notification-icon,
          #forward-button,
          #identity-permission-box,
          #picture-in-picture-button,
          #reader-mode-button,
          #sidebar-button,
          #star-button-box,
          .titlebar-close,
          #trust-icon-container,
          #unified-extensions-button,
          #vertical-spacer {
            display: none !important;
          }

        '';
        userContent = ''
          .personalizeButtonWrapper { display: none; }
          @-moz-document url-prefix("about:newtab"), url-prefix("about:home") {
            .top-site-outer a:focus .tile {
              outline: 2px solid #5294e2 !important;
            }
          }
        '';
      };
    };
    wayland.windowManager.hyprland.settings.bind = [
      { _args = [ "SUPER + D" (lib.generators.mkLuaInline "hl.dsp.exec_cmd('firefox')") ]; }
      { _args = [ "SUPER + SHIFT + D" (lib.generators.mkLuaInline "hl.dsp.exec_cmd('firefox --private-window')") ]; }
    ];
  };
}
