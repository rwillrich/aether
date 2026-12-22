{
  # rwillrich
  users.users.rwillrich = {
    isNormalUser = true;
    description = "Rodrigo Willrich";
    extraGroups = [
      "wheel"
      "networkmanager"
      "audio"
      "gamemode"
      "nordvpn"
    ];
    hashedPassword = "$y$j9T$n9W.1flMhsnYk4EYOQsER0$N/myrqmgCEAFviP59hdF/qsgB5cgGSCDqHUb1O0IUW2";
    linger = true;
  };

  programs._1password-gui.polkitPolicyOwners = [ "rwillrich" ];

  home-manager.users.rwillrich = ./home;
}
