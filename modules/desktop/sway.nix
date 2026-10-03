{config, ...}: let
  inherit (config.flake.lib) commands;
in {
  flake.modules = {
    nixos.sway = {pkgs, ...}: {
      programs.sway = {
        enable = true;
        xwayland.enable = true;
      };
      programs.sway.package = pkgs.swayfx;
      programs.sway.extraSessionCommands = ''
        export XMODIFIERS=@im=fcitx
      '';
    };

    homeManager.sway = {
      config,
      lib,
      pkgs,
      ...
    }: let
      cfg = config.home.desktop.sway;
    in {
      options.home.desktop.sway = with lib; {
        output = mkOption {
          type = types.nullOr (types.attrsOf (types.attrsOf types.str));
          example = {
            "DP-1" = {
              pos = "1080 550";
              res = "3440x1440";
            };
          };
          description = ''
            An attribute set that defines output modules. See
            {manpage}`sway-output(5)`
            for options.
          '';
          default = {};
        };
      };
      config.wayland.windowManager.sway = let
        left = "c";
        down = "t";
        up = "s";
        right = "r";
        modifier = "Mod4";
      in {
        enable = true;
        xwayland = true;
        systemd = {
          enable = true;
          xdgAutostart = false;
        };
        package = pkgs.swayfx;
        checkConfig = false;
        extraConfig = ''
          include ${config.xdg.configHome}/sway/noctalia
          blur enable
          corner_radius 10
          shadows enable
          animation_duration_ms 100
        '';
        config = {
          inherit left down up right modifier;
          inherit (cfg) output;
          bars = [];
          window.titlebar = false;
          input = {
            "*" = {
              xkb_layout = "fr";
              xkb_variant = "bepo_afnor";
              xkb_numlock = "enabled";
              middle_emulation = "enabled";
              tap = "enabled";
            };
            "1386:792:Wacom_Co.,Ltd._Bamboo_Pad,_USB_Mouse" = {
              pointer_accel = "0.5";
              accel_profile = "adaptive";
            };
          };
          floating = {
            inherit modifier;
            titlebar = false;
            criteria = [
              {title = "Steam - Update News";}
            ];
          };
          gaps = {
            smartBorders = "on";
            inner = 10;
            outer = 10;
          };
          startup = [
            {command = "pactl load-module module-switch-on-connect";}
            {command = "${pkgs.mpc}/bin/mpc stop";}
            {command = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";}
            {command = "${pkgs.mozc}/lib/mozc/mozc_server";}
            {command = "${pkgs.fcitx5}/bin/fcitx5 -d";}
          ];
          workspaceAutoBackAndForth = true;
          keybindings = let
            playerctl = "${pkgs.playerctl}/bin/playerctl";
            pamixer = "${pkgs.pamixer}/bin/pamixer";
            xbacklight = "${pkgs.acpilight}/bin/xbacklight";
            lockedBinds =
              lib.mapAttrs' (key: cmd: lib.nameValuePair "--locked ${key}" "exec ${cmd}")
              {
                XF86AudioPlay = "${playerctl} play-pause";
                XF86AudioPause = "${playerctl} pause";
                XF86AudioStop = "${playerctl} stop";
                XF86AudioPrev = "${playerctl} previous";
                XF86AudioNext = "${playerctl} next";
                XF86AudioForward = "${playerctl} position 1+";
                XF86AudioRewind = "${playerctl} position 1-";
                XF86AudioRaiseVolume = "${pamixer} -i 2";
                XF86AudioLowerVolume = "${pamixer} -d 2";
                XF86KbdBrightnessDown = "${xbacklight} -perceived -dec 2";
                XF86KbdBrightnessUp = "${xbacklight} -perceived -inc 2";
                XF86MonBrightnessDown = "${xbacklight} -perceived -dec 2";
                XF86MonBrightnessUp = "${xbacklight} -perceived -inc 2";
                
              };
          in
            {
              "${modifier}+quotedbl" = "workspace number 1";
              "${modifier}+Shift+quotedbl" = "move container to workspace number 1; workspace number 1";
              "${modifier}+guillemotleft" = "workspace number 2";
              "${modifier}+Shift+guillemotleft" = "move container to workspace number 2; workspace number 2";
              "${modifier}+guillemotright" = "workspace number 3";
              "${modifier}+Shift+guillemotright" = "move container to workspace number 3; workspace number 3";
              "${modifier}+parenleft" = "workspace number 4";
              "${modifier}+Shift+parenleft" = "move container to workspace number 4; workspace number 4";
              "${modifier}+parenright" = "workspace number 5";
              "${modifier}+Shift+parenright" = "move container to workspace number 5; workspace number 5";
              "${modifier}+at" = "workspace number 6";
              "${modifier}+Shift+at" = "move container to workspace number 6; workspace number 6";
              "${modifier}+plus" = "workspace number 7";
              "${modifier}+Shift+plus" = "move container to workspace number 7; workspace number 7";
              "${modifier}+minus" = "workspace number 8";
              "${modifier}+Shift+minus" = "move container to workspace number 8; workspace number 8";
              "${modifier}+slash" = "workspace number 9";
              "${modifier}+Shift+slash" = "move container to workspace number 9; workspace number 9";
              "${modifier}+asterisk" = "workspace number 10";
              "${modifier}+Shift+asterisk" = "move container to workspace number 10; workspace number 10";
              
              "${modifier}+h" = "split h";
              "${modifier}+v" = "split v";
              "${modifier}+${left}" = "focus left";
              "${modifier}+${down}" = "focus down";
              "${modifier}+${up}" = "focus up";
              "${modifier}+${right}" = "focus right";
              "${modifier}+Shift+${left}" = "move left";
              "${modifier}+Shift+${down}" = "move down";
              "${modifier}+Shift+${up}" = "move up";
              "${modifier}+Shift+${right}" = "move right";
              "${modifier}+Return" = "exec ${commands.terminal pkgs}";
              "${modifier}+Space" = "exec ${commands.leader pkgs}";
              "Print" = "exec ${commands.print pkgs}";
            }
            // lockedBinds;
        };
      };
    };
  };
}
