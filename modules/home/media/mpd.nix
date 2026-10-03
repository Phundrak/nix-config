{
  flake.modules.homeManager.mpd = {config, ...}: {
    services.mpd = {
      enable = true;
      musicDirectory = "${config.home.homeDirectory}/Music";
      playlistDirectory = "${config.home.homeDirectory}/Music/playlists";
      network.startWhenNeeded = true;
      extraConfig = ''
        follow_outside_symlinks "yes"
        follow_inside_symlinks "yes"

        bind_to_address "localhost"
        auto_update "yes"

        audio_output {
          type "pipewire"
          name "PipeWire"
        }

        audio_output {
          type "fifo"
          name "my_fifo"
          path "/tmp/mpd.fifo"
          format "44100:16:2"
        }
      '';
    };
  };
}
