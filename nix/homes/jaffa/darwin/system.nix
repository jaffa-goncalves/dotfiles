{
  system.defaults = {
    dock = {
      orientation = "left";
      tilesize = 16;
      magnification = false;
      autohide = true;
      show-recents = false;
      static-only = true;
      persistent-apps = [];
      persistent-others = [];
    };

    WindowManager = {
      StandardHideWidgets = true;
      StageManagerHideWidgets = true;
    };

    finder = {
      AppleShowAllExtensions = true;
      ShowPathbar = true;
      FXPreferredViewStyle = "clmv";
    };

    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      ApplePressAndHoldEnabled = false;
    };
  };
}
