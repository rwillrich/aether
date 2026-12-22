{ pkgs, ... }: {
  programs.vim = {
    enable = true;
    defaultEditor = true;
    packageConfigurable = pkgs.vim;

    extraConfig = "
      set expandtab
      set tabstop=2
      set shiftwidth=2
      set scrolloff=5
    ";
  };
}
