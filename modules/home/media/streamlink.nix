{
  flake.modules.homeManager.streamlink = {config, ...}: {
    programs.streamlink = {
      enable = true;
      settings.player = "${config.programs.mpv.package}/bin/mpv";
    };
  };
}
