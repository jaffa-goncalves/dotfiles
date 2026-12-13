{ ... }:

{
  imports = [
    ./nixpkgs.nix
    ./security.nix
    ./nix.nix
    ./homebrew.nix
  ];

  programs.zsh.enable = true;
}
