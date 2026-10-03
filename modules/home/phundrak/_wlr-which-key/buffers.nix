{
  pkgs,
  config,
  lib,
  ...
}: let
  utils = import ./_utils.nix {inherit pkgs lib config;};
  inherit (utils) swaymsg hyprctl script;
in {
  splitv = script {
    name = "sway-splitv";
    sway = "${swaymsg} split v";
    key = "-";
    desc = "Split vertically";
  };
  splith = script {
    name = "sway-splith";
    sway = "${swaymsg} split h";
    key = "/";
    desc = "Split horizontally";
  };
  center = script {
    name = "center-window";
    sway = "${swaymsg} position center";
    hypr = "${hyprctl} dispatch centerwindow";
    key = "c";
    desc = "Center";
  };
  close = script {
    name = "close-window";
    sway = "${swaymsg} kill";
    hypr = "${hyprctl} dispatch killactive";
    key = "d";
    desc = "Close";
  };
  fullscreen = script {
    name = "fullscreen";
    sway = "${swaymsg} fullscreen toggle";
    hypr = "${hyprctl} dispatch fullscreen";
    key = "f";
    desc = "Fullscreen";
  };
  float = script {
    name = "float";
    sway = "${swaymsg} floating toggle";
    hypr = "${hyprctl} dispatch togglefloating";
    key = "F";
    desc = "Float";
  };
  focusUrgent = script {
    name = "focus-urgent";
    hypr = "${hyprctl} dispatch focusurgentorlast";
    key = "u";
    desc = "Focus urgent";
  };
  resize = {
    width = {
      increase = script {
        name = "width-increase";
        sway = "${swaymsg} resize grow width 20px";
        key = "r"; # right
        desc = "Increase width";
      };
      decrease = script {
        name = "width-decrease";
        sway = "${swaymsg} resize shrink width 20px";
        key = "c"; # left
        desc = "Decrease width";
      };
    };
    height = {
      increase = script {
        name = "height-increase";
        sway = "${swaymsg} resize grow height 20px";
        key = "t"; # down
        desc = "Increase height";
      };
      decrease = script {
        name = "height-decrease";
        sway = "${swaymsg} resize shrink height 20px";
        key = "s"; # up
        desc = "Decrease height";
      };
    };
  };
}
