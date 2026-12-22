{ pkgs, ... }: {
  imports = [
    ./disko-configuration.nix
    ./hardware-configuration.nix
    ./modules/hardware/apple/macbook-pro/9-2
    ./modules/hardware/misc/game-optimizations.nix
    ./modules/gnome.nix
    ./modules/home-manager.nix
    ./modules/nix.nix
    ./modules/nixpkgs-exceptions.nix
    ./modules/programs/bash.nix
    ./modules/programs/1password.nix
    ./modules/services/nordvpn.nix
    ./modules/users
  ];

  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.loader.grub = {
    enable = true;
    device = "nodev";
    efiSupport = true;
    efiInstallAsRemovable = true;
    timeoutStyle = "hidden";
  };

  networking.hostName = "antimony";

  networking.networkmanager.enable = true;

  time.timeZone = "America/Sao_Paulo";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocales = [ "pt_BR.UTF-8/UTF-8" ];
    extraLocaleSettings = {
      LC_ADDRESS = "pt_BR.UTF-8";
      LC_MONETARY = "pt_BR.UTF-8";
      LC_PAPER = "pt_BR.UTF-8";
      LC_TELEPHONE = "pt_BR.UTF-8";
      LC_MEASUREMENT = "pt_BR.UTF-8";
      LC_TIME = "pt_BR.UTF-8";
      LC_NUMERIC = "pt_BR.UTF-8";
    };
  };

  console = {
    font = "Lat2-Terminus16";
    keyMap = "us-acentos";
    earlySetup = true;
  };

  services.printing.enable = true;

  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    pulse.enable = true;
  };

  programs.mtr.enable = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  system.stateVersion = "26.11";
}
