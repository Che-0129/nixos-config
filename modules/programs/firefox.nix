{
  home-manager = { inputs, pkgs, lib, ... }: {
    programs.firefox = {
      enable = true;
      package = inputs.firefox-nightly.packages.${pkgs.stdenv.hostPlatform.system}.firefox-nightly-bin;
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
          "langpack-ja@firefox.mozilla.org" = {
            installation_mode = "normal_installed";
            install_url = "https://archive.mozilla.org/pub/firefox/nightly/latest-mozilla-central-l10n/linux-x86_64/xpi/firefox-164.0a1.ja.langpack.xpi";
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
            mdn.metaData.hidden = true;
            perplexity.metaData.hidden = true;
            rakuten.metaData.hidden = true;
            wikipedia-ja.metaData.hidden = true;
            yahoo-jp.metaData.hidden = true;
            yahoo-jp-auctions.metaData.hidden = true;
          };
        };
        settings = {
          "browser.ai.control.sidebarChatbot" = "blocked";
          "browser.mini-window.enabled" = false;
          "browser.newtabpage.activity-stream.showSponsored" = false;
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
          "screenshots.browser.component.enabled" = false;
          "sidebar.main.tools" = null;
          "sidebar.verticalTabs" = true;
          "sidebar.visibility" = "never";
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
          "ui.key.menuAccessKeyFocuses" = false;
        };
        userChrome = ''
          :root {
            --color-accent-primary: #5294e2 !important;
            --button-background-color-active: #5294e259 !important;
            --button-background-color-hover: #5294e240 !important;
            --button-background-color-primary-active: #5294e299 !important;
            --button-background-color-primary-hover: #5294e280 !important;
          }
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
          :root {
            --color-accent-primary: #5294e2 !important;
            --button-background-color-active: #5294e259 !important;
            --button-background-color-hover: #5294e240 !important;
            --button-background-color-primary-active: #5294e299 !important;
            --button-background-color-primary-hover: #5294e280 !important;
          }
          .personalizeButtonWrapper { display: none; }
        '';
      };
    };
    wayland.windowManager.hyprland.settings.bind = [
      { _args = [ "SUPER + D" (lib.generators.mkLuaInline "hl.dsp.exec_cmd('firefox-nightly')") ]; }
      { _args = [ "SUPER + SHIFT + D" (lib.generators.mkLuaInline "hl.dsp.exec_cmd('firefox-nightly --private-window')") ]; }
    ];
  };
}
