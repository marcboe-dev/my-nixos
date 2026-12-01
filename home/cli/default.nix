{pkgs, ...}: {
  imports = [
    ./bash.nix
    ./git.nix
    ./neovim.nix
    ./tmux.nix
    ./yazi.nix
    ./agents.nix
    ./rmpc.nix
  ];

  home.packages = [
    pkgs.bootdev-cli
    pkgs.go # für den Update-Check der CLI und für die Kurse
  ];
}
