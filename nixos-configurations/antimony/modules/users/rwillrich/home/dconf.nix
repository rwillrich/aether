{ lib, pkgs, ... }:
let
  inherit (pkgs.gnomeExtensions) appindicator;
in
{
  home.packages = [ appindicator ];

  dconf = {
    enable = true;

    settings = with lib.gvariant; {
      "org/gnome/desktop/input-sources" = {
        per-window = true;

        sources = [
          (mkTuple [
            "xkb"
            "us+altgr-intl"
          ])
          (mkTuple [
            "xkb"
            "us+alt-intl"
          ])
        ];
      };

      "org/gnome/desktop/interface" = {
        clock-show-weekday = true;
        color-scheme = "prefer-dark";
        enable-hot-corners = false;
        show-battery-percentage = true;
      };

      "org/gnome/desktop/privacy" = {
        remember-recent-files = false;
      };

      "org/gnome/desktop/screen-time-limits" = {
        daily-limit-enabled = false;
        history-enabled = false;
      };

      "org/gnome/desktop/search-providers" = {
        disable-external = true;
      };

      "org/gnome/mutter" = {
        edge-tilling = false;
      };

      "org/gnome/shell" = {
        enabled-extensions = [ appindicator.extensionUuid ];

        favorite-apps = [
          "firefox.desktop"
          "codium.desktop"
          "org.gnome.Console.desktop"
          "org.gnome.Nautilus.desktop"
          "org.gnome.Settings.desktop"
        ];
      };

      "org/gnome/system/location" = {
        enabled = true;
      };

      "system/locale" = {
        region = "pt_BR.UTF-8";
      };
    };
  };
}
