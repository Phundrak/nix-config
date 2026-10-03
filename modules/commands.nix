{
  flake.lib.commands = {
    terminal = pkgs: "${pkgs.kitty}/bin/kitty ${pkgs.tmux}/bin/tmux";
    leader = pkgs: "${pkgs.wlr-which-key}/bin/wlr-which-key";
    print = pkgs: "${pkgs.wlr-which-key}/bin/wlr-which-key -k s";
  };
}
