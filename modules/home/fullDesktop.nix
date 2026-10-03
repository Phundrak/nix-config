{config, ...}: let
  m = config.flake.modules.homeManager;
in {
  flake.modules.homeManager.fullDesktop = {
    imports = [
      m.desktop
      # Media
      m.mpd
      m.mpv
      m.ncmpcpp
      m.streamlink
      # Games
      m.mangohud
      m.game-packages
    ];
    home.dev.vcs.git = {
      cliff = true;
      completeConfig = true;
    };
    services = {
      blanket.enable = true;
      mpris-proxy.enable = true;
      mpd-mpris.enable = true;
      playerctld.enable = true;
    };
  };
}
