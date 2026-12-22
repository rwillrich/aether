{
  withSystem,
  inputs,
  lib,
  pkgs,
  ...
}:
{
  flake.nixosConfigurations.antimony = lib.nixosSystem {
    specialArgs = { inherit inputs; };

    modules = [
      ./configuration.nix
      ({ config, ... }: {
        nixpkgs.overlays = [ inputs.nix-vscode-extensions.overlays.default ];

        environment.systemPackages = withSystem config.nixpkgs.hostPlatform (
          { inputs', ... }: [ inputs'.disko.packages.default ]
        );
      })
      inputs.disko.nixosModules.default
      inputs.home-manager.nixosModules.default
    ];
  };
}
