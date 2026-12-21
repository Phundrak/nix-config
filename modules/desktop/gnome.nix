{config, ...}: let
  m = config.flake.modules.nixos;
in {
  flake.modules.nixos.gnome = {lib, ...}: {
    imports = [m.xserver];

    config.services = {
      displayManager.gdm.enable = lib.mkDefault true;
      desktopManager.gnome.enable = true;
    };
    config.services.gnome = {
      gnome-browser-connector.enable = true;
      games.enable = false;
      gnome-remote-desktop.enable = true;
      gnome-online-accounts.enable = true;
      sushi.enable = true;
    };
  };
}
