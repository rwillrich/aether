{
  programs.secretspec = {
    enable = true;
    package = null;

    settings = {
      defaults.providers = {
        local = "keyring://";

        local-shared = "keyring://secretspec/shared/{profile}/{key}";

        onepassword-personal = "onepassword://Personal";

        onepassword-developer = {
          uri = "onepassword://Developer";
          credentials.service_account_token = "local-shared";
        };

        personal = [ "onepassword-personal" ];

        developer = [ "onepassword-developer" ];
      };
    };
  };
}
