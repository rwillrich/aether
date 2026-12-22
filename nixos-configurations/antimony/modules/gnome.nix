{ pkgs, ... }: {
  # Enable the GDM display manager
  services.displayManager.gdm.enable = true;

  # Enable and configure the GNOME desktop environment
  services.desktopManager.gnome.enable = true;

  services.gnome = {
    # Core OS Services
    core-os-services.enable = true;

    # Core Shell
    core-shell.enable = true;
    gnome-initial-setup.enable = false;
    gnome-remote-desktop.enable = false;
    gnome-user-share.enable = false;
    rygel.enable = false;

    core-apps.enable = true;
    core-developer-tools.enable = false;
    games.enable = false;
  };

  environment.gnome.excludePackages = with pkgs; [
    # Core Shell
    gnome-backgrounds
    gnome-color-manager
    gnome-tour
    gnome-user-docs
    orca

    # Core Apps
    seahorse
    baobab
    decibels
    epiphany
    gnome-calendar
    gnome-clocks
    gnome-contacts
    gnome-maps
    gnome-music
    gnome-weather
    gnome-connections
    showtime
    simple-scan
    yelp
  ];
}
