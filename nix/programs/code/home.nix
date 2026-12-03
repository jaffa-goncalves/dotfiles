{ pkgs, ... }:

{
  imports = [
    ./extensions.nix
    ./settings.nix
  ];

  home.packages = [
    pkgs.nerd-fonts.jetbrains-mono
  ];

  programs.vscode = {
    enable = true;
    package = pkgs.vscode.overrideAttrs (old: {
      postFixup = (old.postFixup or "") + ''
        cache="$out/Applications/Visual Studio Code.app/Contents/Resources/app/node-compile-cache"
        if [ -d "$cache" ]; then
          chmod -R a+rX "$cache"
        fi
      '';
    });
  };
}