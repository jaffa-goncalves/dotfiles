{ pkgs, lib, ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings."github.com" = {
      HostName = "github.com";
      User = "git";
      IdentityFile = "~/.ssh/id_ed25519";
      AddKeysToAgent = "yes";
    } // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
      UseKeychain = "yes";
    };

    settings."msl-gui-test" = {
  HostName = "127.0.0.1";
  Port = 12222;
  User = "mslgui";
  IdentityFile = "/Users/jaffa/.lima/_config/user";
  IdentitiesOnly = true;
  UserKnownHostsFile = "/Users/jaffa/.ssh/known_hosts_msl_gui_test";
  StrictHostKeyChecking = true;
};

includes = [
  "~/.lima/msl-base/ssh.config"
  "~/.ssh/config.d/*.conf"
];

};
}