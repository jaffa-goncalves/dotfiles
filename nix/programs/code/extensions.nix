{ pkgs, ... }:

{
  programs.vscode.profiles.default.extensions =
    with pkgs.vscode-extensions; [
      # Appearance
      catppuccin.catppuccin-vsc
      catppuccin.catppuccin-vsc-icons

      # Nix
      jnoortheen.nix-ide

      # Python
      ms-python.python
      ms-python.debugpy
      ms-python.vscode-pylance
      ms-python.vscode-python-envs

      # Rust
      rust-lang.rust-analyzer

      # Build systems
      ms-vscode.makefile-tools

      # Configuration languages
      redhat.vscode-yaml
      tamasfe.even-better-toml

      # Markdown and knowledge management
      davidanson.vscode-markdownlint
      foam.foam-vscode
      shd101wyy.markdown-preview-enhanced
      yzhang.markdown-all-in-one

      # Documents
      chrischinchilla.vscode-pandoc

      # Web development

      # Writing
      streetsidesoftware.code-spell-checker

      # SSH
      ms-vscode-remote.remote-ssh

    ] ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
      {
        name = "sysml-v2-support";
        publisher = "JamieD";
        version = "0.64.0";
        sha256 = "sha256-/zfiY+qj8fBhr94SLBgdCdg5aOzU05KoIA0dMrMHFOs=";
      }
    ];
}
