{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:
let
  packageNameIn = names: pkg: lib.elem (lib.getName pkg) names;
in
{
  imports = [
    "${modulesPath}/installer/cd-dvd/installation-cd-minimal-combined.nix"
  ];

  nix.channel.enable = false;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  nixpkgs.config = {
    allowUnfreePredicate = packageNameIn [ "broadcom-sta" ];
    allowInsecurePredicate = packageNameIn [ "broadcom-sta" ];
  };

  boot.initrd.kernelModules = [ "wl" ];
  boot.kernelModules = [ "wl" ];
  boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];

  services.mbpfan.enable = true;

  programs.vim = {
    enable = true;
    defaultEditor = true;
    package = (pkgs.vim.override { }).customize {
      name = "vim";
      vimrcConfig = {
        packages.myPlugins = with pkgs.vimPlugins; {
          start = [ vim-sensible ];
        };

        customRC = ''
          filetype on
          filetype plugin on
          filetype indent on
          syntax on
          set shiftwidth=2
          set tabstop=2
          set expandtab
          set nobackup
          set scrolloff=10
          set nowrap
          set incsearch
          set ignorecase
          set smartcase
          set showcmd
          set showmode
          set showmatch
          set hlsearch
          set history=1000
          set wildmenu
          set wildmode=list:longest
        '';
      };
    };
  };
}
