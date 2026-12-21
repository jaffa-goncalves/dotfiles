{ ... }:

{
  imports = [
    ./aliases.nix
    ./functions.nix
    ./integrations.nix
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    defaultKeymap = "emacs";

    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    envExtra = ''
      typeset -U path PATH

      path=(
        /run/current-system/sw/bin
        "/etc/profiles/per-user/$USER/bin"
        "$HOME/.nix-profile/bin"
        /nix/var/nix/profiles/default/bin
        $path
      )
    '';

    history = {
      path = "$HOME/.zsh_history";
      size = 5000;
      save = 5000;
      share = true;
      ignoreDups = true;
      ignoreSpace = true;
    };
  };
}
