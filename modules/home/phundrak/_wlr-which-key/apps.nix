{
  pkgs,
  config,
  ...
}: let
  app-launcher = import ../../cli/_scripts/launcher.nix {inherit pkgs;};
  ytplay = import ../../cli/_scripts/ytplay.nix {inherit pkgs;};
in {
  browser = {
    key = "b";
    desc = "Browser";
    cmd = "zen";
  };
  qutebrowser = {
    key = "B";
    desc = "Qutebrowser";
    cmd = "${pkgs.qutebrowser}/bin/qutebrowser";
  };
  discord = {
    key = "d";
    desc = "Discord";
    cmd = "${pkgs.discord}/bin/discord";
  };
  emacs = {
    key = "e";
    desc = "Emacs";
    cmd = "${config.programs.emacs.package}/bin/emacsclient -c -n";
  };
  gimp = {
    key = "g";
    desc = "Gimp";
    cmd = "${pkgs.gimp}/bin/gimp";
  };
  handy = {
    key = "h";
    desc = "Handy";
    cmd = "pkill -USR2 -n handy";
  };
  file-manager = {
    key = "n";
    desc = "Luciole";
    cmd = "luciole";
  };
  rofi = {
    bluetooth = {
      key = "b";
      desc = "Bluetooth";
      cmd = "${pkgs.rofi-bluetooth}/bin/rofi-bluetooth";
    };
    calc = {
      key = "c";
      desc = "calc";
      cmd = "rofi -show calc";
    };
    emoji = {
      key = "e";
      desc = "Emoji";
      cmd = "rofi -show emoji";
    };
    app-menu = {
      key = "r";
      desc = "App Menu";
      cmd = "${app-launcher}/bin/app-launcher";
    };
    ssh = {
      key = "s";
      desc = "SSH";
      cmd = "rofi -show ssh";
    };
    youtube = {
      key = "y";
      desc = "YouTube";
      cmd = "${ytplay}/bin/ytplay";
    };
  };
}
