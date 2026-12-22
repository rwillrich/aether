{ lib, ... }: {
  programs.firefox = {
    enable = true;

    policies = {
      AIControls = {
        Default = {
          Value = "blocked";
          Locked = true;
        };
      };

      AllowedDomainsForApps = "";
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = true;
      BrowserDataBackup = false;
      CNSA2KeyAgreementEnabled = true;
      ContentAnalysis.Enabled = false;

      Cookies = {
        Behavior = "reject-foreign";
        BehaviorPrivateBrowsing = "reject-foreign";
        Locked = true;
      };

      DefaultBrowserSettingEnabled = false;
      DisableAccounts = true;
      DisableAppUpdate = true;
      DisableFirefoxStudies = true;
      DisableMasterPasswordCreation = true;
      DisableProfileImport = true;
      DisableProfileRefresh = true;
      DisableSystemAddonUpdate = true;
      DisableTelemetry = true;
      DisplayBookmarksToolbar = "newtab";
      DisplayMenuBar = "default-off";

      DNSOverHTTPS = {
        Enabled = true;
        Locked = true;
      };

      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Category = "strict";
      };

      EncryptedMediaExtensions.Enabled = true;

      ExtensionSettings = {
        "*" = {
          installation_mode = "blocked";
          blocked_install_message = "Extension installed in NixOS system configuration.";
        };

        # 1Password: Password Manager
        "{d634138d-c276-4fc8-924b-40a0ea21d284}" = {
          installation_mode = "force_installed";
          default_area = "navbar";
          private_browsing = true;
        };
      };

      ExtensionUpdate = false;

      FirefoxHome = {
        Search = true;
        TopSites = false;
        SponsoredTopSites = false;
        Highlights = false;
        Stories = false;
        SponsoredStories = false;
        Widgets.Enabled = false;
        Locked = true;
      };

      FirefoxSuggest = {
        WebSuggestions = false;
        SponsoredSuggestions = false;
        OnlineEnabled = false;
        Locked = true;
      };

      GenerativeAI = {
        Enabled = false;
        Locked = true;
      };

      Homepage = {
        StartPage = "previous-session";
        NewTabOnRestore = false;
      };

      HttpsOnlyMode = "force_enabled";
      InstallAddonsPermission.Default = false;
      LegacySameSiteCookieBehaviorEnabled = false;
      MicrosoftEntraSSO = false;
      NewTabPage = true;
      NoDefaultBookmarks = true;
      OfferToSaveLogins = false;
      OverrideFirstRunPage = "";
      PasswordManagerEnabled = false;

      PDFjs = {
        Enabled = true;
        EnablePermissions = true;
      };

      PopupBlocking = {
        Default = false;
        Locked = true;
      };

      PostQuantumKeyAgreementEnabled = true;
      PrivateBrowsingModeAvailability = 0;
      PromptForDownloadLocation = false;
      SearchBar = "unified";

      SearchEngines = {
        Default = "DuckDuckGo No-AI";
        PreventInstalls = true;

        Add = [
          (
            let
              querySettings = [ "q={searchTerms}" ];

              searchSettings = [
                # General
                "k1=-1" # Advertisements: Off
                "kaj=m" # Units of Measure: Metric
                "kbn=-1" # Video Previews on Hover: Off
                "kak=-1" # Install DuckDuckGo - Links: Off
                "kax=-1" # Install DuckDuckGo - Reminders: Off
                "kaq=-1" # Privacy Newsletters - Form: Off
                "kap=-1" # Privacy Newsletters - Reminders: Off
                "kau=-1" # Help Improve DuckDuckGo: Off

                # Appearance
                "kbi=1" # Compact Results: On

                # Privacy
                "k5=2" # Video Playback: Open on third-party site
              ];

              suggestSettings = [ "type=list" ];

              toQueryString = lib.concatStringsSep "&";

              searchParams = toQueryString (querySettings ++ searchSettings);

              suggestParams = toQueryString (querySettings ++ suggestSettings);
            in
            {
              Name = "DuckDuckGo No-AI";
              Description = "DuckDuckGo with AI features disabled";
              Icon = "https://noai.duckduckgo.com/favicon.ico";
              Alias = "@ddg";
              URLTemplate = "https://noai.duckduckgo.com/?${searchParams}";
              SuggestURLTemplate = "https://noai.duckduckgo.com/ac/?${suggestParams}";
            }
          )
          {
            Name = "Nixpkgs";
            Description = "NixOS Search: Nixpkgs";
            Icon = "https://search.nixos.org/favicon.ico";
            Alias = "@np";
            URLTemplate = "https://search.nixos.org/packages?query={searchTerms}&channel=unstable";
          }
          {
            Name = "NixOS Options";
            Description = "NixOS Search: NixOS Options";
            Alias = "@no";
            URLTemplate = "https://search.nixos.org/options?query={searchTerms}&channel=unstable";
          }
          {
            Name = "Home Manager Options";
            Description = "NixOS Search: Home Manager Options";
            Alias = "@hmo";
            URLTemplate = "https://search.nixos.org/options?query={searchTerms}&channel=unstable&source=home_manager";
          }
          {
            Name = "NixOS Wiki";
            Description = "NixOS Wiki";
            Alias = "@nw";
            URLTemplate = "https://wiki.nixos.org/w/index.php?search={searchTerms}";
            SuggestURLTemplate = "https://wiki.nixos.org/w/api.php?search={searchTerms}&action=opensearch&format=json&formatversion=2";
          }
          {
            Name = "nix.dev";
            Description = "Official documentation for getting things done with Nix.";
            Alias = "@nd";
            URLTemplate = "https://nix.dev/search.html?q={searchTerms}";
          }
        ];

        Remove = [
          "DuckDuckGo"
          "Google"
          "Bing"
          "Perplexity"
          "Wikipedia (en)"
        ];
      };

      SearchSuggestEnabled = false;
      ShowHomeButton = false;
      SkipTermsOfUse = true;
      StartDownloadsInTempDirectory = false;
      TranslateEnabled = false;

      UserMessaging = {
        ExtensionRecommendations = false;
        FeatureRecommendations = false;
        UrlbarInterventions = false;
        SkipOnboarding = true;
        MoreFromMozilla = false;
        FirefoxLabs = false;
        Locked = true;
      };

      VisualSearchEnabled = false;
      WindowsSSO = false;
    };
  };
}
