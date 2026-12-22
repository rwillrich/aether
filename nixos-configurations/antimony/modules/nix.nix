{
  nix = {
    # Disable channels
    channel.enable = false;

    settings = {
      # Enable flakes
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      allowed-users = [ "@users" ];
      trusted-users = [ "@wheel" ];

      extra-substituters = [ "https://nix.wimpys.world" ];
      extra-trusted-public-keys = [
        "nix.wimpys.world-1:fphFHD2f+iEG5G81lFRgU84MB6N9ScHGFvB6D64tLmo="
      ];
    };
  };
}
