{
  boot.kernel.sysctl = {
    "kernel.split_lock_mitigate" = 0;
    "vm.max_map_count" = 2147483642;
  };

  boot.kernelParams = [ "split_lock_detect=off" ];
}
