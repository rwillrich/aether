{ config, ... }: {
  # Broadcom BCM4331 proprietary drivers
  boot = {
    initrd.kernelModules = [ "wl" ];
    kernelModules = [ "wl" ];
    extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
  };
}
