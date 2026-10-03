{
  pkgs,
  config,
  lib,
  ...
}: let
  utils = import ./_utils.nix {inherit pkgs lib config;};
  inherit (utils) swaymsg script;
in {
  reload = script {
    key = "r";
    desc = "Reload config";
    name = "reload-wm-config";
    sway = "${swaymsg} reload";
  };
}
