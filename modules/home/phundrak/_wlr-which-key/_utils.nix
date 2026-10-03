{
  pkgs,
  lib,
  config,
  ...
}: rec {
  swayPkg = config.wayland.windowManager.sway.package;
  swaymsg = "${swayPkg}/bin/swaymsg";
  hyprPkg = config.wayland.windowManager.hyprland.package;
  hyprctl = "${hyprPkg}/bin/hyprctl";
  script = {
    name,
    key,
    desc,
    sway ? null,
    hypr ? null,
    cmd ? null,
    keep-open ? false,
  }: let
    swayPrefix = "${pkgs.procps}/bin/pidof -x sway &&";
    hyprPrefix = "${pkgs.procps}/bin/pidof -x Hyprland &&";
    cmdEmpty = cmd: cmd == null || cmd == "";
    toCmd = prefix: cmd:
      if (cmdEmpty cmd)
      then null
      else "${prefix} ${cmd}";
    swayCmd = toCmd swayPrefix sway;
    hyprCmd = toCmd hyprPrefix hypr;
    scriptCmds = lib.lists.remove null [swayCmd hyprCmd];
    pkg = pkgs.writeShellScriptBin name (lib.strings.join "\n" scriptCmds);
  in {
    inherit key desc keep-open;
    cmd =
      if (cmdEmpty cmd)
      then "${pkg}/bin/${name}"
      else cmd;
  };
}
