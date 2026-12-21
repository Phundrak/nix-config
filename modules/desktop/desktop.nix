{config, ...}: let
  m = config.flake.modules.homeManager;
in {
  flake.modules.homeManager.desktop = {
    imports = [
      m.sway
      m.noctalia
      m.kdeconnect
      m.kitty
      m.obs
      m.rofi
      m.spotify
      m.theme
      m.wl-kbptr
      m.wlr-which-key
    ];
  };
}
