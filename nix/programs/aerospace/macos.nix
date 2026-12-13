{ lib, ... }:

{
  xdg.configFile."aerospace/aerospace.toml".source =
    ../../../aerospace/aerospace.toml;

  # The TOML enables start-at-login. Also handle the current login session.
  home.activation.startAeroSpace = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    if /usr/bin/pgrep -x -u "$UID" AeroSpace >/dev/null; then
      run /opt/homebrew/bin/aerospace reload-config
    else
      run /usr/bin/open -g -a AeroSpace
    fi
  '';
}
