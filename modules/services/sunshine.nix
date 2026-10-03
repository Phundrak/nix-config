{
  flake.modules.nixos.sunshine = {
    config,
    lib,
    ...
  }:
    with lib; let
      cfg = config.mySystem.services.sunshine;
      swaypkg = config.programs.sway.package;
      sway = "${swaypkg}/bin/sway";
    in {
      options.mySystem.services.sunshine = {
        enable = mkEnableOption "Enables Sunshine";
        autostart = mkEnableOption "Enables autostart";
      };
      config.services.sunshine = mkIf cfg.enable {
        inherit (cfg) enable;
        autoStart = cfg.autostart;
        capSysAdmin = true;
        openFirewall = true;
        settings = {
          sunshine_name = config.mySystem.networking.hostname;
          locale = "en_GB";
          system_tray = "enabled";
          output_name = 1;
          csrf_allowed_origins = "192.168.1.86,marpa,localhost";
        };
        applications.apps = let
          defaultPrep = [
            {
              do = "${sway} output DP-2 mode \${SUNSHINE_CLIENT_WIDTH}x\${SUNSHINE_CLIENT_HEIGHT}@\${SUNSHINE_CLIENT_FPS}Hz pos 0 0 scale 1 transform normal";
              undo = "${sway} output DP-2 mode 2560x1080@60Hz pos 0 0 scale 1 transform 270";
            }
          ];
        in [
          {
            name = "Desktop";
            image-path = "desktop.png";
            prep-cmd = defaultPrep;
          }
          {
            name = "Low Res Desktop";
            image-path = "desktop.png";
            prep-cmd = defaultPrep;
          }
          {
            name = "Steam Big Picture";
            detached = ["setsid steam steam://open/bigpicture"];
            prep-cmd = defaultPrep;
            image-path = "steam.png";
          }
          {
            name = "OpenTTD";
            cmd = "openttd";
            image-path = "/home/phundrak/.config/sunshine/covers/igdb_18074.png";
            prep-cmd = defaultPrep;
          }
          {
            name = "OpenMW";
            cmd = "openmw";
            image-path = "/home/phundrak/.config/sunshine/covers/igdb_24775.png";
            prep-cmd = defaultPrep;
          }
          {
            name = "Vintage Story";
            cmd = "flatpak run at.vintagestory.VintageStory";
            image-path = "/home/phundrak/.config/sunshine/covers/igdb_69547.png";
            prep-cmd = defaultPrep;
          }
        ];
      };
    };
}
