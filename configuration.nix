{ user, ... }:

{
  # Determinate already manages the Nix daemon, so nix-darwin shouldn't.
  nix.enable = false;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin"; # use x86_64-darwin for Intel CPU

  system.primaryUser = user;
  users.users.${user} = {
    home = "/Users/${user}";
  };
  system.stateVersion = 6;
  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      KeyRepeat = 2;          # fast key repeat
      InitialKeyRepeat = 15;  # short delay before repeat
      _HIHideMenuBar = false;  # auto-hide the menu bar
      AppleShowAllExtensions = true;
    };
    magicmouse = {
      MouseButtonMode = "TwoButton";
    };
    dock = {
      autohide = true;
      show-process-indicators = false;
      show-recents = false;
    };
    finder = {
      ShowStatusBar = true;
      ShowPathbar = true;
    };
    finder.FXPreferredViewStyle = "Nlsv";  # list view by default
    finder.CreateDesktop = false;          # clean desktop
    CustomUserPreferences = {
      "com.apple.finder" = {
        ShowSidebar = true;
      };
      NSGlobalDomain.NSUserKeyEquivalents = {
        "Lock Screen" = "\uF716"; # F19
      };
    };
    trackpad.Clicking = true;              # tap to click
  };
  nix-homebrew = {
    enable = true;
    autoMigrate = true;
    inherit user;
  };
  homebrew = {
    enable = true;
    onActivation.cleanup = "zap";  # remove anything not listed here
    onActivation.autoUpdate = true;
    onActivation.extraFlags = [ "--force" ];
    brews = [
      "herdr"
      "node"
      "git"
      "azure-cli"
      "gh"
    ];
    casks = [
      "wezterm"
      "claude-code"
      "font-fira-code"
      "git-credential-manager"
      "dotnet-sdk"
      "copilot-cli"
    ];
  };
}
