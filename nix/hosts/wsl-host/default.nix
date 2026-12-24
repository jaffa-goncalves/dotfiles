{
  hostname = "wsl-host";
  platform = "x86_64-linux-linux";
  backend = "home-manager";

  users = [
    {
      home = ../../homes/jaffa;
      profile = "work";
    }
  ];

  primaryUser = "jaffa";
  modules = [];
}