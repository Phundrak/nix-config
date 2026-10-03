{
  pkgs,
  config,
  lib,
  ...
}: let
  utils = import ./_utils.nix {inherit pkgs lib config;};
  inherit (utils) swaymsg script;
in {
  logout = script {
    key = "l";
    desc = "Logout";
    name = "logout";
    hypr = "uwsm stop";
    sway = "${swaymsg} exit";
  };
  suspend = {
    key = "s";
    desc = "Suspend";
    cmd = "systemctl suspend";
  };
  reboot = {
    key = "r";
    desc = "Reboot";
    cmd = "systemctl reboot";
  };
  poweroff = {
    key = "o";
    desc = "Poweroff";
    cmd = "systemctl poweroff";
  };
}
