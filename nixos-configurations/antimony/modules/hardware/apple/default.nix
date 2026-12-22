{ lib, ... }: {
  # Enable the FacetimeHD firmware for Mac webcams
  hardware.facetimehd.enable = lib.mkDefault true;

  # Enable the MacBook Pro fan service
  services.mbpfan.enable = lib.mkDefault true;
}
