{
  flake.modules.homeManager.theme = {
    pkgs,
    config,
    ...
  }: {
    gtk = {
      enable = true;
      colorScheme = "dark";
      iconTheme = {
        name = "Nordzy-icons";
        package = pkgs.nordzy-icon-theme;
      };
      theme = {
        package = pkgs.nordic;
        name = "Nordic";
      };
      gtk4.theme = config.gtk.theme;
    };
    home.pointerCursor = {
      enable = true;
      gtk.enable = true;
      hyprcursor.enable = config.wayland.windowManager.hyprland.enable;
      name = "Nordzy-cursors";
      package = pkgs.nordzy-cursor-theme;
      size = 12;
    };
    qt.enable = true;
  };
}
