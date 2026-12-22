{ lib, ... }:
let
  packageNameIn = names: pkg: lib.elem (lib.getName pkg) names;
in
{
  nixpkgs.config = {
    # Allow list for unfree packages
    allowUnfreePredicate = packageNameIn [
      "1password"
      "1password-cli"
      "broadcom-sta"
      "facetimehd-firmware"
      "intel-ocl"
    ];

    # Allow list for insecure packages
    allowInsecurePredicate = packageNameIn [ "broadcom-sta" ];
  };
}
