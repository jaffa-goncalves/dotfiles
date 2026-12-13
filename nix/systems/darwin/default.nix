{ ... }:

{
  imports = [
    ./nixpkgs.nix
    ./security.nix
    ./nix.nix
    ./homebrew.nix
  ];

  programs.zsh.enable = true;

  environment.extraInit = ''
    export PATH="/run/current-system/sw/bin:/etc/profiles/per-user/$USER/bin:$PATH"
  '';
}
