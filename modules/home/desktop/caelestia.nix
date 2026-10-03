{inputs, ...}: {
  flake-file.inputs.caelestia-shell = {
    url = "github:caelestia-dots/shell/v2.5.0";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.homeManager.caelestia = {
    config,
    lib,
    pkgs,
    ...
  }:
    with lib; let
      cfg = config.home.desktop.caelestia;
      inherit (pkgs.stdenv.hostPlatform) system;
    in {
      imports = [inputs.caelestia-shell.homeManagerModules.default];

      options.home.desktop.caelestia = {
        idleTimeout = mkOption {
          description = "Idle duration in seconds before locking the session";
          default = 60 * 60; # an hour
          type = types.int;
        };
      };
      config.programs.caelestia = let
        fixedCli = inputs.caelestia-shell.inputs.caelestia-cli.packages.${system}.default.overrideAttrs (old: {
          preBuild =
            (old.preBuild or "")
            + ''
              export SETUPTOOLS_SCM_PRETEND_VERSION=1
            '';
        });
      in {
        enable = true;
        package = inputs.caelestia-shell.packages.${system}.with-cli.override {
          hyprland = config.wayland.windowManager.hyprland.package;
          caelestia-cli = fixedCli;
        };
        cli = {
          enable = true;
          settings.theme.enableGtk = true;
          package = fixedCli;
        };
        systemd = {
          enable = true;
          target = "graphical-session.target";
          environment = ["QT3_QPA_PLATFORMTHEME=gtk3"];
        };
        settings = {
          paths.wallpaperDir = "~/Pictures/Wallpapers/nord";
          general = {
            apps = {
              terminal = ["kitty"];
              audio = ["pavucontrol"];
              playback = ["mpv"];
              explorer = ["${pkgs.nemo-with-extensions}/bin/nemo"];
            };
            idle = {
              inhibitWhenAudio = true;
              timeouts = [
                {
                  timeout = cfg.idleTimeout;
                  idleAction = "lock";
                }
              ];
            };
          };
          background = {
            desktopClock.enabled = true;
            visualiser.enabled = true;
          };
          dashboard = {
            enabled = true;
            showOnHover = true;
          };
          launcher = {
            enabled = true;
            showOnHover = false;
            useFuzzy = {
              apps = true;
              schemes = true;
              wallpapers = true;
            };
          };
          osd.enableMicrophone = true;
          bar = {
            # status = {
            #   showAudio = true;
            #   showKbLayout = false;
            # };
            tray.compact = true;
          };
          session.commands = {
            logout = ["uwsm" "stop"];
            shutdown = ["systemctl" "poweroff"];
            hibernate = ["systemctl" "hibernate"];
            reboot = ["systemctl" "reboot"];
          };
          utilities.toasts = {
            capsLockChanged = false;
            numLockChanged = false;
            kbLayoutChanged = false;
          };
        };
      };
    };
}
