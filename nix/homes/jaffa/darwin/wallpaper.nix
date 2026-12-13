{ pkgs, ... }:

{
  home.file."Pictures/Wallpapers/desktop.mp4".source =
    pkgs.fetchurl {
      url = "https://example.com/wallpaper.mp4";
      hash = "sha256-U7f7DQLKa75Ae8htsg6zsHAEqR2QTQ3L0hedmCEQVsk=";
    };
}
