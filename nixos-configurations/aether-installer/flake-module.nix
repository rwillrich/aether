{ withSystem, lib, ... }: {
  flake.nixosConfigurations.aether-installer = lib.nixosSystem {
    modules = [ ./configuration.nix ];
  };
}
