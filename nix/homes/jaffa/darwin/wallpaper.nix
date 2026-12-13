{ pkgs, ... }:

let
  wallpaper = pkgs.fetchurl {
    url = "https://example.com/wallpaper.mp4";
    hash = "sha256-U7f7DQLKa75Ae8htsg6zsHAEqR2QTQ3L0hedmCEQVsk=";
  };
in
{
  system.activationScripts.postActivation.text = ''
    mkdir -p "/Users/Shared/Aerial/My Videos"

    ln -sfn "${wallpaper}" \
      "/Users/Shared/Aerial/My Videos/desktop.mp4"
  '';
}
