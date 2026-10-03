{pkgs, ...}: let
  screenshot = import ../../cli/_scripts/screenshot.nix {inherit pkgs;};
  screen-cmd = "${screenshot}/bin/screenshot";
in {
  screenshot = {
    key = "Print";
    desc = "Screenshot";
    cmd = screen-cmd;
  };
  delayed = {
    key = "d";
    desc = "Delayed";
    cmd = "${screen-cmd} -d 3";
  };
  delayed-edit-copy = {
    key = "D";
    desc = "Select, Delay, Edit, and Copy";
    cmd = "${screen-cmd} -secd 3";
  };
  edit-copy = {
    key = "e";
    desc = "Select, Edit, and Copy";
    cmd = "${screen-cmd} -sec";
  };
  gimp = {
    key = "g";
    desc = "Select, Gimp, and Copy";
    cmd = "${screen-cmd} -sgc";
  };
  select-copy = {
    key = "s";
    desc = "Select and Copy";
    cmd = "${screen-cmd} -sc";
  };
}
