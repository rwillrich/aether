{ pkgs, ... }: {
  languages.nix.enable = true;

  git-hooks.hooks = {
    treefmt.enable = true;
  };

  treefmt = {
    enable = true;

    config.programs = {
      nixfmt = {
        enable = true;
        strict = true;
        indent = 2;
        width = 80;
      };

      taplo.enable = true;

      yamlfmt.enable = true;
    };
  };
}
