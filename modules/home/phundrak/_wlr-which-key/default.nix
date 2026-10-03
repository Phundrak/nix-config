{
  config,
  pkgs,
  lib,
  ...
}: {
  config.home.desktop.wlr-which-key.settings = {
    font = "Cascadia Code 12";
    background = "#3b4252d0";
    color = "#eceff4";
    border = "#2e3440";
    border_width = 2;
    corner_r = 10;
    rows_per_column = 5;
    column_padding = 25;
    inhibit_compositor_keyboard_shortcuts = true;
    auto_kbd_layout = true;
    menu = let
      args = {inherit pkgs config lib;};
      apps = import ./apps.nix args;
      buffer = import ./buffers.nix args;
      configuration = import ./configuration.nix args;
      power = import ./power.nix args;
      screenshot = import ./screenshot.nix args;
      plock = import ../../cli/_scripts/plock.nix args;
      app-launcher = import ../../cli/_scripts/launcher.nix {inherit pkgs;};
    in [
      {
        key = "space";
        desc = "App Menu";
        cmd = "${app-launcher}/bin/app-launcher";
      }
      {
        key = "a";
        desc = "Apps";
        submenu = [
          apps.browser
          apps.qutebrowser
          apps.discord
          apps.emacs
          apps.gimp
          apps.handy
          apps.file-manager
          {
            key = "r";
            desc = "Rofi";
            submenu = [
              apps.rofi.bluetooth
              apps.rofi.calc
              apps.rofi.emoji
              apps.rofi.app-menu
              apps.rofi.ssh
              apps.rofi.youtube
            ];
          }
        ];
      }
      {
        key = "b";
        desc = "Buffers";
        submenu = [
          buffer.splitv
          buffer.splith
          buffer.center
          buffer.close
          buffer.fullscreen
          buffer.float
          buffer.focusUrgent
          {
            key = ".";
            desc = "Resize";
            submenu = [
              buffer.resize.width.increase
              buffer.resize.width.decrease
              buffer.resize.height.increase
              buffer.resize.height.decrease
            ];
          }
        ];
      }
      {
        key = "w";
        desc = "Windows";
        submenu = [
          buffer.splitv
          buffer.splith
          buffer.center
          buffer.close
          buffer.fullscreen
          buffer.float
          buffer.focusUrgent
          {
            key = ".";
            desc = "Resize";
            submenu = [
              buffer.resize.width.increase
              buffer.resize.width.decrease
              buffer.resize.height.increase
              buffer.resize.height.decrease
            ];
          }
        ];
      }
      {
        key = "c";
        desc = "Configuration";
        submenu = [configuration.reload];
      }
      {
        key = "l";
        desc = "Lock session";
        cmd = "${plock}/bin/plock";
      }
      {
        key = "p";
        desc = "Power";
        submenu = [power.logout power.suspend power.reboot power.poweroff];
      }
      {
        key = "s";
        desc = "Screenshots";
        submenu = [
          screenshot.screenshot
          screenshot.delayed
          screenshot.delayed-edit-copy
          screenshot.edit-copy
          screenshot.gimp
          screenshot.select-copy
        ];
      }
      {
        key = "m";
        desc = "Mouse Warp";
        cmd = "${pkgs.wl-kbptr}/bin/wl-kbptr";
      }
      {
        key = "M";
        desc = "Mouse click";
        cmd = "${pkgs.wl-kbptr}/bin/wl-kbptr -o modes=floating,click -o mode_floating.source=detect";
      }
    ];
  };
}
