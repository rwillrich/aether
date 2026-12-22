{
  imports = [
    ./dconf.nix
    ./fonts.nix
    ./programs/bash.nix
    ./programs/devenv.nix
    ./programs/direnv.nix
    ./programs/firefox.nix
    ./programs/git.nix
    ./programs/pavucontrol.nix
    ./programs/secretspec.nix
    ./programs/ssh.nix
    ./programs/starship.nix
    ./programs/vim.nix
    ./programs/vscodium.nix
  ];

  home.stateVersion = "26.11";
}
